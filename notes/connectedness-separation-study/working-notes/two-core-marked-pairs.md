# When a marked set meets pairs of Polish subcandidates

This informal note concerns the hypothesis of the
[carrier construction](two-core-carrier-shift.md). A candidate is a
nontrivial Polish biconnected space without a dispersion point.
A subcandidate is Polish in its own topology. Call a point a centre
if it disperses some nondegenerate connected subset, with no
regularity assumption on that subset.

Suppose a candidate $Y$ has a countable subset $T$ meeting the
intersection of every two subcandidates. It suffices to assume
this for subcandidates closed in the complement of a countable
subset of $T$ together with finitely many other points, since all
the restrictions below can be taken in that form.

**Claim.** There is a subcandidate $W$ such that two nondegenerate
connected subsets of $W$ with disjoint traces on $T$ must both
have the **same dispersion point outside $T$**. Conversely each
such centre in $W$ gives a pair of this kind.

If some subcandidate of $W$ has only countably many centres outside
$T$, add them to the marked set there. The carrier construction then
gives a positive answer to the two-core question. In the other case,
every subcandidate of $W$ has uncountably many centres outside $T$.
After one puncture at any such centre in that subcandidate, there
are countably infinitely many pairwise disjoint countable dispersion
sets contained in $T$. If $T$ is closed discrete in $Y$, these sets
are already closed in the punctured subcandidate.

**In particular, a closed countable set meeting all pairs of
subcandidates suffices for a positive answer**, even if it has
accumulation points. The last argument below gives the two closed
cores in the many-centre case. This is conditional. We do not know
that a candidate with such a marked set exists.

## Passing to arbitrary connected subsets

Write $t(C)=C\cap T$. A nondegenerate connected set $C$ without
a dispersion point gives a subcandidate with exactly its trace.
Take its closure in the ambient candidate minus $T\setminus t(C)$.
This closure is Polish and connected. Any dispersion point of it
would have to belong to $C$ and disperse $C$. We may perform the
same operation inside any subcandidate. Two nondegenerate connected
sets have connected union by biconnectedness. Any dispersion point
of their union must disperse both sets, so their union works for
the closure argument if they have distinct dispersion points.

First pass to a subcandidate $W$ in which every nondegenerate
connected subset meets every subcandidate on $T$. If this already
holds, take $Y$. Otherwise let $C$ miss a subcandidate $Z$ on $T$.
We may take $Z$ closed off $T\setminus t(Z)$ by the closure argument.
Then $C$ must have a dispersion point $p$, since otherwise its
closure as above would contradict the hypothesis. Take
$W=Z\setminus\{p\}$, still a candidate by
[finite removal](../../../lean/TopologyByExample/Theorems/CompactBiconnectedObstructions.lean#L508).
For any nondegenerate connected $D\subseteq W$, the union $C\cup D$
cannot have a dispersion point since the only possible one is $p$
by [uniqueness](../../../lean/TopologyByExample/Theorems/ConnectedCuts/Conj5CounterexampleObstruction.lean#L61)
and $D$ misses it. Its trace must therefore meet that of every
subcandidate inside $W$. Only $D$ can supply that meeting.

Now let $C,D\subseteq W$ be nondegenerate connected sets missing
one another on $T$. By the preceding paragraph and the closure
argument both have dispersion points, say $p,q$. Suppose $p\ne q$.
Split $C\setminus\{p\}$ into two nonempty clopens $H_0,H_1$.
Each $C_i=H_i\cup\{p\}$ is connected, since a clopen side missing
$p$ would be clopen in $C$. The union $C_0\cup D$ therefore gives
a subcandidate in $W$ with its exact trace. Puncture this subcandidate
at $p$. Its trace misses $C_1$, a contradiction. Thus $p=q$, and
this point is outside $T$ by disjointness. Conversely the same
splitting at any centre outside $T$ gives the required pair.

## Dispersion after puncturing a centre

In a subcandidate of $W$ let $p\notin T$ disperse a nondegenerate
connected $C$. Choose infinitely many disjoint nonempty clopens
$H_i$ of $C\setminus\{p\}$ by repeated splitting. This is possible
since the puncture is crowded and totally disconnected. Every
nondegenerate connected set in the punctured subcandidate must
meet each $H_i\cup\{p\}$ on $T$, since it cannot itself have
dispersion point $p$. Thus the $t(H_i)$ disperse it, as claimed.
Their closedness for general $T$ does not follow from being traces
of relative clopens.

## Separating two traces by taking the opposite arms

Suppose $W$ has two distinct centres $p,q$ outside $T$. Choose
witnesses $C,D$ in $W$. We may take each witness Polish. For
example choose one arm together with $p$ as above and close it in
$W$ minus the points of $T$ outside its trace. Its trace still
misses the opposite arm together with $p$, so the claim forces
this closure to have dispersion point $p$. Use this closure as
the new $C$, and likewise at $q$.

Split the two Polish witnesses again into arms $H_0,H_1$ of
$C\setminus\{p\}$ and $K_0,K_1$ of $D\setminus\{q\}$. Put
$$
Z=((H_0\cup\{p\})\cup(K_0\cup\{q\}))\setminus\{p,q\}.
$$
Before the punctures the union is Polish since it is a finite
union of $G_\delta$ sets in $W$, and is a candidate since the two
connected sets have different dispersion points. Hence $Z$ is a
candidate. Each nondegenerate connected subset of $Z$ meets both
$t(H_1)$ and $t(K_1)$ by the claim applied to the omitted arms
with their respective centres.

The closures in $Z$ of these two traces are disjoint. Indeed
$\overline{H_1}^{\,W}$ misses $H_0$ by relative closedness in
the first punctured witness, and $\overline{K_1}^{\,W}$ misses
$K_0$ for the same reason. These two exclusions cover $Z$.
Thus even for arbitrary $T$ the closures in $Z$ of
$Z\cap t(H_1)$ and $Z\cap t(K_1)$ are disjoint closed dispersion
sets. When $T$ is closed they are countable, as required. When
$T$ is arbitrary this last countability step is missing.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
