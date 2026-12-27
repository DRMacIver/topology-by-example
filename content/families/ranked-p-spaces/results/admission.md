---
name: 'Truncating an admitted support'
order: 1
status: lean
lean: TopologyByExample.RankedP.admission
---
## Statement

For the first three rules we have $X_c\subseteq X_s\subseteq X_f$. For each label
$a\in\Gamma$ and each set of labels $M$, some $b\in\Gamma$ satisfies
$r(b)=r(a)$ and $S(b)=S(a)\cap M$.

## Proof

Any set of at most $\mathfrak c$ labels can be attached to a new
root of prescribed rank and tag. Index the children by a subset
of $\mathbb R$ using an injection of the set into $\mathbb R$.

For a countable set of admitted labels choose the rank above all
their ranks, using regularity of $\mathfrak c^+$. The set itself
serves as a sparsity test everywhere. Thus $X_c\subseteq X_s$.
The bound on the number of children gives $X_s\subseteq X_f$.

For truncation use the new root with rank $r(a)$ and children
$S(a)\cap M$. Every test witnessing sparsity still works after
deleting children, so both admission conditions persist. $\blacksquare$
