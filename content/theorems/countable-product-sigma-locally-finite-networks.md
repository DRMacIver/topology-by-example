---
name: 'σ-locally finite networks in countable products'
kind: general
concerns: {properties: [sigma-locally-finite-network]}
status: lean
lean: TopologyByExample.SigmaLocallyFiniteNetwork.pi
---
## Statement

A countable product of spaces with
[σ-locally finite networks](../properties/sigma-locally-finite-network.md)
has a σ-locally finite network.

## Proof

In the $i$th factor take a network $\bigcup_n\mathcal N_{i,n}$
with each $\mathcal N_{i,n}$ locally finite. For each finite
set $F$ of coordinates and each function $k\colon F\to\mathbb N$,
form the family of cylinders
$$
  \{x:x_i\in N_i\text{ for all }i\in F\},
  \qquad N_i\in\mathcal N_{i,k(i)}.
$$
This family is locally finite. Around a point restrict each
coordinate $i\in F$ to a neighbourhood meeting just finitely
many members of $\mathcal N_{i,k(i)}$. Only finitely many tuples
of choices can give cylinders meeting the resulting neighbourhood.

There are countably many pairs $(F,k)$. The union of the families
is a network, since at a point of a basic open set one can refine
each of its finitely many coordinate restrictions by a network
member containing the corresponding coordinate of the point.
$\blacksquare$
