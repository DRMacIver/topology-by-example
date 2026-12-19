---
name: Local connectedness from a σ-locally finite network in an extremally disconnected Baire space with open orbits
kind: implication
hypotheses: [open-orbits, baire, sigma-locally-finite-network, extremally-disconnected]
conclusion: locally-connected
status: lean
lean: TopologyByExample.OrbitInteriors.locallyConnected
---
## Statement

Every [extremally disconnected](../properties/extremally-disconnected.md)
[Baire space](../properties/baire.md) with
[open homeomorphism orbits](../properties/open-orbits.md) and a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
is [locally connected](../properties/locally-connected.md).

## Proof

Fix $x$ and choose a [countable family of open neighbourhoods refining all regular open neighbourhoods of $x$](open-orbits-baire-network-regular-open-neighbourhoods.md).
Their closures are clopen by extremal disconnectedness. Every clopen
neighbourhood of $x$ is regular open and closed, so it contains one of these
closures. Enumerate the closures as $K_0,K_1,\ldots$, repeating terms if
necessary.

We claim that $x$ has a smallest clopen neighbourhood. Otherwise, starting
with $C_0=K_0$, choose clopen neighbourhoods $C_{n+1}$ of $x$ strictly
contained in $C_n$ and contained in $K_n$. Indeed, intersect $C_n$ with a
clopen neighbourhood of $x$ missing some point of $C_n$, and then with $K_n$.

The differences $C_n\setminus C_{n+1}$ are pairwise disjoint nonempty open
sets. Let $A$ be the union of the even differences and $B$ the union of the
odd ones. Every clopen neighbourhood of $x$ contains all sufficiently late
differences, so it meets both $A$ and $B$. The closures of $A$ and $B$ are
clopen, hence both contain $x$. This is impossible, since disjoint open
sets in an extremally disconnected space have disjoint closures. Indeed,
each open set misses the closure of the other, which is itself open.

Let $C$ be the smallest clopen neighbourhood of $x$. Every nonempty open
subset of $C$ has $x$ in its closure, since otherwise the complement of
that closure would be a clopen neighbourhood of $x$ missing part of $C$.
Thus any two nonempty open subsets of $C$ intersect. Every open
neighbourhood of $x$ contained in $C$ is therefore connected, giving a
connected open neighbourhood base at $x$. $\blacksquare$
