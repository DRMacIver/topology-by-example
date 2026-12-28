---
name: Homotopy and homology of the roots of a discrete tail extension
kind: transfer
operator: discrete-tail-extension
clauses:
  - [~result.abelian-fundamental-group, arg1.abelian-fundamental-group]
  - [~result.finite-fundamental-group, arg1.finite-fundamental-group]
  - [~result.finitely-generated-fundamental-group, arg1.finitely-generated-fundamental-group]
  - [~result.torsion-free-fundamental-group, arg1.torsion-free-fundamental-group]
  - [~result.aspherical, arg1.aspherical]
  - [~result.semilocally-simply-connected, arg1.semilocally-simply-connected]
  - [~result.trivial-first-homology, arg1.trivial-first-homology]
  - [~result.torsion-free-homology, arg1.torsion-free-homology]
  - [~result.finitely-generated-homology, arg1.finitely-generated-homology]
status: lean
lean: TopologyByExample.DiscreteTailExtension.groups
---
## Statement

The following properties pass from the
[discrete tail extension](../operators/discrete-tail-extension.md)
of $X$ to $X$.

- [Abelian](../properties/abelian-fundamental-group.md),
  [finite](../properties/finite-fundamental-group.md),
  [finitely generated](../properties/finitely-generated-fundamental-group.md)
  or [torsion-free](../properties/torsion-free-fundamental-group.md)
  fundamental groups
- [Asphericity](../properties/aspherical.md) and
  [semilocal simple connectivity](../properties/semilocally-simply-connected.md)
- [Trivial first homology](../properties/trivial-first-homology.md),
  [torsion-free homology](../properties/torsion-free-homology.md)
  or [finitely generated homology](../properties/finitely-generated-homology.md)

## Proof

The root inclusion $i$ and the projection $p$ are continuous and
$p\circ i$ is the identity. Thus each homotopy group of $X$ at $x$
is a retract of the corresponding group of the extension at $i(x)$.
The same holds for integral homology in each degree. A group retract
is both a subgroup and a quotient, so the indicated group properties
pass to these retracts.

For semilocal simple connectivity choose a neighbourhood of $i(x)$
whose loops based at $i(x)$ contract in the extension. A loop based
at $x$ in its inverse image under $i$ has a contraction after
composition with $i$. Composing this contraction with $p$ gives a
contraction in $X$ through loops based at $x$. $\blacksquare$
