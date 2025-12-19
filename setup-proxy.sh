#!/bin/bash

# Determine the target path based on whether the src directory exists
if [ -d "./src" ]; then
    TARGET_FILE="./src/proxy.ts"
else
    TARGET_FILE="./proxy.ts"
fi

# Write the content to the file
# We use 'EOF' (quoted) to prevent the shell from interpreting 
# special characters like backslashes inside the regex string.
cat > "$TARGET_FILE" << 'EOF'
import { clerkMiddleware } from '@clerk/nextjs/server'

export default clerkMiddleware()

export const config = {
  matcher: [
    // Skip Next.js internals and all static files, unless found in search params
    '/((?!_next|[^?]*\\.(?:html?|css|js(?!on)|jpe?g|webp|png|gif|svg|ttf|woff2?|ico|csv|docx?|xlsx?|zip|webmanifest)).*)',
    // Always run for API routes
    '/(api|trpc)(.*)',
  ],
}
EOF

echo "✅ Successfully created $TARGET_FILE"

