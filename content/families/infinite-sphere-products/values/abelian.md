---
property: abelian-fundamental-group
value: true
when: [abelian]
status: lean
lean: TopologyByExample.InfiniteSphereProducts.abelian
lean_proof: "(TopologyByExample.InfiniteSphereProducts.abelian b o a).mpr h_abelian"
---
The [retraction](../index.md) and simple connectivity of the sphere give the
group of $B$. For $L$ and $L\times T$ this is infinite cyclic by van Kampen
and simple connectivity of $T$.

For $M$, take the breadth-first tree of the comparability graph from $0$
with neighbours visited in increasing order. Label tree edges by $1$,
$g_{3,7}=b$ and $g_{2,8}=a$. Scan the chains $i<j<k$ in lexicographic
order, using $g_{ij}g_{jk}=g_{ik}$ to eliminate a generator immediately
when two labels are known. Starting with $29$ labelled edges the successive
totals are $61,66,72,74,77,82,90,93,95,97,101,103$.
Only triangles $(4,11,19)$ and $(4,16,26)$ give nonempty cyclically reduced
relators, $b^{-1}a^{-1}b^{-3}a^{-1}$ and $ab^{-1}a^{-1}b$.
Thus $a$ and $b$ commute and $(ab^2)^2=1$. Using $b$ and $ab^2$ as generators
gives $\mathbb Z\times\mathbb Z/2$. $\blacksquare$
