---
name: The clopen order of a discrete remainder
kind: general
concerns:
  operators: [discrete-remainder]
  properties: [compact, zero-dimensional, t2]
status: lean
lean: PaperOmegaStar.modFinClopens
references:
- source: rodrigues-katowice
  locator: Accompanying proof, clopens and inclusion modulo finite sets
---
## Statement

For any set $X$, write $X^*$ for its
[discrete remainder](../operators/discrete-remainder.md) and
$A^*=\{p\in X^*:A\in p\}$. The map $[A]\mapsto A^*$ is an
order isomorphism from $\mathcal P(X)/\mathrm{Fin}$ onto the clopen
subsets of $X^*$ ordered by inclusion. Here $[A]\le[B]$ means
$A\setminus B$ is finite, and equality means finite symmetric difference.

## Proof

An [ultrafilter](ultrafilter-space-extremally-disconnected.md) is
*free* if it contains no finite set, equivalently if it contains
every cofinite set. The sets $A^*$ form a clopen base and are closed
under finite unions by the rule for complements in an ultrafilter.

*Comparison.* If $A\setminus B$ is finite, every free ultrafilter
containing $A$ contains $B$, by intersecting $A$ with the complement
of $A\setminus B$. If $A\setminus B$ is infinite, it and the cofinite
sets have the finite intersection property. Extend them to an
ultrafilter. It is a point of $A^*$ outside $B^*$. Thus the map is
well defined and preserves and reflects order.

*Surjectivity.* The space $X^*$ is compact. Otherwise it would have a
cover by basic clopens with no finite subcover. The complements in $X$
of their representatives, together with all cofinite sets, would have
the finite intersection property since a point outside any finite
subfamily contains all the corresponding complements. Extending to an
ultrafilter gives a point missed by the cover. Now any clopen is compact
and covered by basic clopens inside it, hence a finite union of them
and itself basic. $\blacksquare$
