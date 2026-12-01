---
name: The product of two arc connected spaces is arc connected
kind: transfer
operator: product
rule: all-implies
property: arc-connected
status: lean
lean: instance
---
## Statement

The product of two arc connected spaces is arc connected.

## Proof

For distinct endpoints $(x,y)$ and $(x',y')$, choose paths in the two factors, taking an injective path in a coordinate where the endpoints differ. Their product is continuous and is injective because that coordinate is injective. $\blacksquare$
