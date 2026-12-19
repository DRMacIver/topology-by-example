---
name: The acyclic order complex with Higman fundamental group
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.HigmanRealization.pathConnected, lean_proof: "TopologyByExample.HigmanRealization.pathConnected.nonempty"}
lean:
  type: TopologyByExample.HigmanRealization.Space
  module: TopologyByExample.Spaces.HigmanRealization
forms:
  subject: the acyclic order complex with Higman fundamental group
---
## Definition

Give the set $\{0,\ldots,83\}$ the partial order specified by the covers below.
Take the geometric realisation $A$ of its order complex. The vertices are the
84 points, and the nonempty simplices are the nonempty chains in the order.

| Point | Immediate predecessors |
| --- | --- |
| 25 | 0, 24 |
| 26 | 2, 14 |
| 27 | 1, 16 |
| 28 | 8, 24 |
| 29 | 10, 17 |
| 30 | 12, 14 |
| 31 | 11, 15 |
| 32 | 13, 15 |
| 33 | 11, 17 |
| 34 | 12, 17 |
| 35 | 13, 17 |
| 36 | 11, 24 |
| 37 | 0, 3, 16 |
| 38 | 4, 5, 16 |
| 39 | 1, 11, 12 |
| 40 | 9, 12, 13 |
| 41 | 3, 4, 9 |
| 42 | 2, 5, 17 |
| 43 | 1, 10, 15 |
| 44 | 11, 13, 14 |
| 45 | 3, 5, 6, 8 |
| 46 | 2, 4, 7, 13 |
| 47 | 7, 8, 10, 14 |
| 48 | 18, 23 |
| 49 | 18, 20 |
| 50 | 19, 24 |
| 51 | 18, 19 |
| 52 | 18, 19 |
| 53 | 19, 21, 22 |
| 54 | 20, 23 |
| 55 | 20, 24 |
| 56 | 21, 23 |
| 57 | 22, 23 |
| 58 | 21, 23 |
| 59 | 22, 23 |
| 60 | 20, 24 |
| 61 | 21, 22, 24 |
| 62 | 55, 60 |
| 63 | 6, 9, 52 |
| 64 | 0, 10, 51, 52 |
| 65 | 56, 57, 58, 59 |
| 66 | 49, 50, 52, 55 |
| 67 | 48, 52, 53, 56 |
| 68 | 12, 48, 51, 53, 59 |
| 69 | 15, 52, 53, 57, 58 |
| 70 | 7, 16, 49, 50, 51, 60 |
| 71 | 54, 55, 56, 57, 61 |
| 72 | 54, 58, 59, 60, 61 |
| 73 | 62, 65, 71, 72 |
| 74 | 62, 65, 66, 67, 68, 69, 70 |
| 75 | 25, 28, 37, 41, 43, 47, 63, 69 |
| 76 | 27, 29, 30, 33, 43, 44, 68, 70 |
| 77 | 26, 31, 32, 34, 36, 40, 42, 47, 70 |
| 78 | 6, 72 |
| 79 | 8, 72 |
| 80 | 9, 14, 15, 16, 17, 71, 72 |
| 81 | 35, 38, 41, 42, 44, 47, 63, 78, 79 |
| 82 | 25, 27, 29, 31, 39, 40, 41, 42, 44, 45, 46, 47, 64, 67, 68, 69, 78, 80 |
| 83 | 26, 28, 30, 32, 33, 34, 35, 36, 37, 38, 39, 43, 45, 46, 63, 64, 66, 70, 79, 80 |

## Description

The [fundamental group](abelian-fundamental-group.md) of this
[acyclic](acyclic.md) complex is Higman's group
$$
\langle x_0,x_1,x_2,x_3\mid x_{i+1}x_i x_{i+1}^{-1}=x_i^2
\text{ for }i\in\mathbb Z/4\rangle .
$$
It is [infinite](finite-fundamental-group.md) and
[torsion-free](torsion-free-fundamental-group.md). In
[products with simply connected spaces](../../families/marked-cw-products/index.md)
it supplies the fundamental group without changing the homology of the other factors.
