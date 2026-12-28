---
name: Productive Lindelöfness and countable powers
origin: here
status: open
literature_search: 'A search for results on productive Lindelöfness and countable powers found the question for regular Hausdorff spaces but no answer with unrestricted spaces and partners.'
properties: [productively-lindelof, powerfully-lindelof]
combinations: [[productively-lindelof, ~powerfully-lindelof]]
references:
  - source: tall-2011-productively
    locator: 'Problem 2, pp. 1–2'
    note: 'Both factors are assumed to be regular Hausdorff.'
  - source: qagt-v29n2-p91-tall
    locator: 'Problem 1.2'
    note: 'The regular Hausdorff version.'
---
## Statement

Suppose that $X\times Y$ is [Lindelöf](../properties/lindelof.md)
for **every** Lindelöf space $Y$. Must $X^{\mathbb N}$ be Lindelöf?
In other words, is every [productively Lindelöf](../properties/productively-lindelof.md)
space [powerfully Lindelöf](../properties/powerfully-lindelof.md)?

## Finite powers and countable powers

All [finite powers](../theorems/productively-lindelof-implies-omega-lindelof.md)
are Lindelöf, by induction using the previous power as the next
partner. This induction gives no information at the first limit
stage. For [Alster spaces](../properties/alster.md) both
[productive](../theorems/alster-implies-productively-lindelof.md)
and [powerful](../theorems/alster-implies-powerfully-lindelof.md)
Lindelöfness hold. The same is true for strategically Menger spaces
by the [product argument](../theorems/strategically-menger-implies-productively-lindelof.md)
and the [countable power argument](../theorems/strategically-menger-implies-powerfully-lindelof.md).

## Separation assumptions

A related question restricts $X$ to regular Hausdorff spaces and
requires the product hypothesis only for regular Hausdorff Lindelöf
partners. This changes both quantifiers. A counterexample to the
question above which is itself regular Hausdorff would answer that
question as well.
