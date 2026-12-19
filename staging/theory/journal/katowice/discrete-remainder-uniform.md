---
name: Every infinite set carries a uniform ultrafilter
kind: general
concerns:
  operators: [discrete-remainder]
status: lean
lean: TopologyByExample.DiscreteRemainder.exists_uniform
---
## Statement

For each infinite set $X$ there is a free ultrafilter $p$ on $X$
with $\min\{|A|:A\in p\}=|X|$. Such an ultrafilter is called
*uniform* since all its members have size $|X|$.

## Proof

Put $\kappa=|X|$. The complements of subsets of size less than
$\kappa$ form a proper filter since a union of two sets of size
less than an infinite cardinal still has size less than that
cardinal. Extend this filter to an
[ultrafilter](ultrafilter-space-extremally-disconnected.md).
The initial filter bounds the empty chain. A nonempty chain of
proper filter extensions has a proper filter as its union. Zorn's
lemma therefore gives a maximal proper extension. It contains the complement
of each set that cannot be adjoined to it, as some filter member
must miss that set. The resulting ultrafilter has no member of size
less than $\kappa$, since it already contains the complement of
every such set. In particular it is free. $\blacksquare$
