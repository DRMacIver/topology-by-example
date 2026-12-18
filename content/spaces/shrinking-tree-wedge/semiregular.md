---
value: true
status: lean
lean: instance
---
In a neighbourhood of $p$ keep every whole arm it contains. In each
remaining arm take a regular open neighbourhood of the root inside
the given trace, using [semiregularity of the tree](../ultrafilter-block-tree/semiregular.md).
Their union is open and contains $p$. It agrees with the interior of
its closure off $p$ because the punctured arms are open, so it is
regular open.

Away from $p$ choose a regular open neighbourhood in the corresponding
arm inside the given neighbourhood and missing the
[closed root](../ultrafilter-block-tree/t1.md).
Its closure misses the punctured parts of all other arms. Every
neighbourhood of $p$ contains whole other arms, so $p$ cannot belong
to the interior of this closure. Thus the neighbourhood remains
regular open in the wedge. $\blacksquare$
