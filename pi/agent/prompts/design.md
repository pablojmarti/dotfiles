---
description: Attack a design I wrote, before any code
argument-hint: "<design or decision file>"
---
Design file: $@

I wrote this. Find what is wrong with it. Change no files.
1. Run `sh scripts/check-refs.sh <the file>` and quote its last line. For each problem it lists, say which name is wrong.
2. Read docs/ARCHITECTURE.md and every file in docs/decisions/. Name each rule there that this design breaks, quoting the rule.
3. For each function and each piece of state the design names, find the code it touches. Quote file:line for anything the design gets wrong about the code as it is now.
4. List the three biggest risks, worst first. For each: what goes wrong, and what I would see on screen or in a test.
5. Give the strongest alternative in five lines or fewer, and the one case where it is better than mine.
6. If the file has a "What breaks it today" list, check each line against the code and add any place it missed.
End with one line. If check-refs.sh listed a problem, or step 2 named a broken rule, or step 3 found the design wrong about the code, that line is "Change first: <the one thing to change first>". Only when all three found nothing is it "Ready to plan". A risk from step 4 alone does not block.
