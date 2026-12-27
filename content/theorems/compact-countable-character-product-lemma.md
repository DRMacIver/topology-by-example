---
name: Countable outer bases at products of compact sets
kind: general
concerns:
  properties: [has-compact-set-of-countable-character, countable-type, pointwise-countable-type]
status: lean
lean: TopologyByExample.countableCharacter_pi
---
## Statement

A product of countably many compact sets of countable character in
their respective spaces has countable character in the product space.

## Proof

Let $K=\prod_i K_i$ and fix countable outer bases at the $K_i$.
Take boxes formed by restricting finitely many coordinates to members
of these bases. There are countably many such boxes, all open and
containing $K$.

If none lies in some open neighbourhood $U$ of $K$, there is an
ultrafilter containing all the boxes and the complement of $U$.
Indeed, every finite intersection of boxes contains another box.
Each projected ultrafilter contains all neighbourhoods of $K_i$,
so it converges to some $x_i\in K_i$. Otherwise each point of $K_i$
would have an open neighbourhood outside that ultrafilter and finitely
many of these would cover $K_i$, a contradiction. Thus the original
ultrafilter converges to $(x_i)\in K$ while containing the complement
of $U$. This contradiction proves the claim. $\blacksquare$
