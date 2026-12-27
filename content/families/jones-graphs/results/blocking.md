---
name: 'Keeping a constraint through later changes'
order: 32
status: lean
lean: TopologyByExample.JonesGraph.Room.box_job
---
## Statement

In the setting of [cycle relocation](relocation.md), suppose every
cycle satisfying one specified interval constraint is
[simple and either fully marked or wholly unmarked](cycles.md).
After enlarging the partial graph and the set of marks and making
an arbitrarily small change to the approximation frozen on the old
marks, the following holds. For every sufficiently close approximation
frozen on the enlarged set of marks, each cycle satisfying this
constraint has marked first input.

## Proof

The constrained cycles form a compact set. A simple root has a small
interval about it on which the difference of the two sides of the
root equation has derivative of one strict sign. Each root determines
at most one cycle. Thus the compact set is discrete and finite.

Choose an open interval about each first input, small enough that
the derivative difference retains one strict sign throughout the
interval for all nearby approximations. This is possible by joint
continuity. By compactness of the input constraints, all constrained
cycles for sufficiently close approximations have first input in the
union of these intervals. Each interval allows at most one root, even
when the remaining inputs are unrestricted.

Different original cycles have disjoint sets of inputs. Indeed
different positions use disjoint intervals $K_i$, and equality at the
same position determines the whole cycle. For each wholly unmarked
cycle in turn, [relocate it](relocation.md) with first input in its
chosen interval. Protect the current marks and every input of the
remaining unmarked cycles. Thus the latter remain exact and unmarked
until their turn. Keep all changes inside the neighbourhood ensuring
the previous bounds.

Each interval now contains a fully marked root, possibly with some
inputs outside the prescribed $K_i$. All those roots persist on
freezing the enlarged set of marks. By uniqueness, every constrained
cycle of a sufficiently close frozen approximation has one of these
marked first inputs. $\blacksquare$
