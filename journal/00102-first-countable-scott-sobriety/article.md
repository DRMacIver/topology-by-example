Take two points $x$ and $y$ of an irreducible closed set $A$. Every
open neighborhood of $x$ meets every open neighborhood of $y$ in $A$.
Can we find a single point of $A$ belonging to all those neighborhoods
at once?

In the Scott topology of a directed complete partial order, this asks
for a point of $A$ above both $x$ and $y$. If every pair has such an
upper bound, $A$ is directed. Its supremum then belongs to $A$ and has
closure exactly $A$. Doing this for every irreducible closed set proves
sobriety.

### What countable local bases give us

[Zhengmao He](https://arxiv.org/abs/2612.04077) gives a locally compact
Scott space of a directed complete partial order that fails sobriety.
His example fails first countability. In Problem 4.6 he asks whether
adding first countability to local compactness suffices. We prove that
it does under coherence, meaning that intersections of two compact
saturated sets are compact.

It suffices to list the members of countable open local bases at $x$
and $y$. Local compactness and irreducibility let us choose
nonempty compact sets inside $A$, one inside each listed open set, with
each compact set lying in the relative interior of the previous one.
We have no closedness assumption on these compact sets. The main theorem
gives a common point of these compact sets. Once we have the sequence,
this intersection theorem needs no local compactness assumption.

### Finite chains and a common choice of limits

The countable ordinals in the proof of
[He and Zhang's second-countable theorem](https://arxiv.org/abs/2610.17759)
give a way to measure how far a point can be extended upwards through
the compact sets. We use these ordinals to choose one finite nondecreasing
sequence of each length. Entries may repeat. The first entries form one column, the second
entries another, and so on.

The rows need not agree where they overlap. We arrange that
each entry either lies below every later entry of its column or has a
neighborhood missing all of them. Thus whenever a term is a limit along
a free ultrafilter on the rows, every later term of that column lies
above it. If the ultrafilter concentrates on terms that are limits,
we can use this observation to find a directed set of limits whose
supremum is a greatest limit. In the other case we use a theorem from
[the earlier paper on core-compact spaces](https://topologybyexample.com/journal/00068/).
In a first-countable coherent space,
the limits of an ultrafilter form a directed set whenever the set is
nonempty and the ultrafilter omits it.

Using the same ultrafilter in every column makes the greatest limits
form a nondecreasing sequence. Their supremum is the point we were looking for. The resulting
sobriety theorem also holds under core-compactness, since the earlier
paper supplies local compactness in this setting. In particular, none
of the coherent counterexamples asked for in TBE-OP-6122, TBE-OP-6123,
TBE-OP-6128 and TBE-OP-6129 can exist.
