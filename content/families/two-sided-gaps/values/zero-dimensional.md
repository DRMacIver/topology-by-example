---
property: zero-dimensional
value: true
status: lean
lean: instance
references:
  - source: bardyla-nyikos-zdomskyy-2025
    locator: 'Lemma 6.1, p. 15 of the preprint'
    note: 'zero-dimensionality and regularity'
---
Each block $N_s(\beta,\alpha,F)$ is open by
[construction](../index.md). To see it is closed, consider a positive
ordinal point outside it. At a point on the same side above $\alpha$ take
a block with lower endpoint $\alpha$. At a point of index $\xi\leq\beta$
omit the finite set $C_s(\xi)\setminus C_s(\beta)$. At a point on the
other side omit the intersection of its layer with $C_s(\alpha)$. This
intersection is finite because the two layers at the larger of the two
indices are disjoint and the families increase modulo finite sets.

Hence the blocks and the isolated singletons, which are closed by
[$T_1$](t1.md), form a clopen base. In particular the space is
[completely regular](../../../theorems/zero-dimensional-implies-completely-regular.md). $\blacksquare$
