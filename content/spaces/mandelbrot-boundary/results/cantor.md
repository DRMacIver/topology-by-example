---
name: 'Real cut points avoiding a countable set'
status: lean
lean: TopologyByExample.exists_mandelbrot_cantor_two_rays
order: 12
---
## Statement

Given a countable set $D\subseteq\mathbb R$, there is a closed embedding of
$\{0,1\}^{\mathbb N}$ into $\mathbb R$ whose values lie on $B$ outside $D$.
Each is infinitely renormalisable, disconnects both $M$ and $B$ on deletion and
is the landing point of exactly two external rays.

## Proof

Use the real prime tunings of periods two and three. To obtain them take
[real centres](../../mandelbrot-interior/results/real-centres.md) of these periods.
The tuning decomposition places each centre in a prime copy whose period divides
its exact period, so the periods agree. By uniqueness of straightening, reflection
conjugates each prime tuning to the tuning of the reflected copy. The reflected copy contains the same centre, so uniqueness of the prime
copy through a centre gives the same copy and its tuning commutes with reflection.

For a binary sequence take the corresponding infinite nest of the two tunings.
By [shrinking](../../mandelbrot-set/results/shrinking.md) its intersection is a
single point. The point is real by reflection symmetry and is on $B$ since every
copy meets $B$, as in the [attraction proof](../../mandelbrot-interior/results/attraction.md).
The prefix property of prime copies says that two words whose copies meet are
comparable by extension. Thus distinct sequences select distinct points.
A long common prefix confines both points to a copy of small diameter, giving
continuity. Compactness makes this a closed embedding.

By [real separation](real-cuts.md) and the [component count](accesses.md), at
least two rays land at each selected point other than the two real endpoints.
Only [countably many](branching.md) have more than two. Exclude these exceptions,
the endpoints and $D$ by listing their preimages in the sequence space. If the list
is empty keep the whole space. Otherwise list with repetitions and fix digit $2n$
opposite to digit $2n$ of the $n$th excluded sequence. The free odd digits give a
closed copy of the binary sequence space missing the list. Each remaining point
also disconnects $B$ by the [puncture criterion](punctures.md). $\blacksquare$
