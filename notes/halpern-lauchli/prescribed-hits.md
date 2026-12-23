# Prescribing exactly the successful indices

One difficulty in applying a theorem about infinitely many hits is that an
infinite set can be small for the ideal of interest. The following lemma
lets us prescribe a large set of hits, with control over the input too.

For an ideal $I$ as in [the guide](applications.md), fix $A\in I^+$.
Let $H:2^A\to 2^A$ satisfy

* $H(B)\subseteq B$.
* The decision $k\in H(B)$ uses only $B\cap[0,k]$.
* $H(B)$ is infinite whenever $B$ is infinite.

There exist $D\subseteq A$ in $I^+$ and a continuous map
$\Theta:2^D\to 2^A$ such that for **every** $C\subseteq D$,
$$
   \Theta(C)\cap D=H(\Theta(C))=C.
$$
Moreover, for $k\in D$ the input $C\cap[0,k]$ determines
$\Theta(C)\cap[0,k]$. In the gaps between elements of $D$ the construction
can look ahead to the next element of $D$.

**Proof.** For each $n$ and prefix $s\subseteq A\cap[0,n)$, all but
finitely many $k\in A$ have a witness $u\subseteq A\cap[0,k]$ with
$$
 u\cap[0,n)=s,\qquad H(u)=H(s)\cup\{k\}.
$$
Indeed, if infinitely many $k\ge n$ fail, append precisely those indices
to $s$. There must be a first new hit. Truncating at that hit gives the
forbidden witness, by the prefix assumption.

Let $R_n$ be the set of $k\in A$ that work for every prefix at every
cutoff $i\le n$. Each $R_n$ is cofinite in $A$. Take a positive diagonal
$D$, so $D\subseteq R_0$ and $k<\ell$ in $D$ implies $\ell\in R_{k+1}$.
Fix a witness for every admissible choice. Starting with the empty prefix,
process $k\in D$ in order. Take the cutoff one past the preceding element
of $D$, or zero at the first step. If $k\notin C$, leave the prefix
unchanged, skipping the whole block. If $k\in C$, use the fixed witness
to extend the prefix. It adds exactly one hit at $k$, which must itself
belong to the witness. Later blocks cannot disturb these decisions. The
union of the prefixes is the required $\Theta(C)$. The stated prefix
property implies continuity since $D$ is unbounded. $\square$

Only the ability to diagonalise sets cofinite in the initial reservoir is
needed here. The stronger diagonal hypothesis in the guide is used to
obtain the reservoir and the perfect sets.

The Lean proof in [PrescribedHits.lean](../../lean/TopologyByExample/Theorems/ParameterizedHL/PrescribedHits.lean) gives the
explicit prefix bound in the field `SectionOn.agree`. This is a modulus
of continuity. The statement records the bound directly.

## The product theorem

For a colouring $g$ fix $A,P,e$ from the positive level theorem. Let $H(B)$
be **all** the $k\in B$ at which the colour on the entire product of
levels, for history $B\cap k$, is $e$. This has the three required
properties. We can therefore prescribe any $C\subseteq D$ as the exact
success set, using the input $B=\Theta(C)$. In particular $C=D$ forces
the successful indices themselves to be positive.

For a sequence in a $k$-Menger space, start with a reservoir on which
the sequence has no compact bound and use the ideal of compact traces.
Then the points indexed by the successes still have no compact bound. For [every infinite MAD family](../../lean/TopologyByExample/Theorems/ParameterizedHL/MadLevels.lean),
at least $\mathfrak a$ different members meet the successes infinitely,
by [the trace argument](psi-hits.md). For a free selective ultrafilter
the success set itself can belong to the ultrafilter.

There is a reason to allow the input to change. If the colour is the
parity of the history size, dropping the first element reverses the
colour at every remaining index. We cannot generally insist on getting
the same prescribed colour at every point of the unmodified input.

## The Borel version

Apply the lemma to the selector in [the function-space argument](borel-subsequences.md).
Such a prefix selector extends uniquely to finite sets by the same decisions,
using an arbitrary infinite continuation of each prefix. For $C\in[D]^\omega$
the selected sequence at $B=\Theta(C)$ is now exactly
$$
  \bigl(f_{c_m}(\Theta(C),x)\bigr)_{m\in\omega},
  \qquad c_m=\text{the }m\text{-th element of }C .
$$
It converges uniformly in $C$ and $x$, with the same error bounds and,
for real values, the same monotonicity conclusion. The continuous extensions
are obtained by composing with $\Theta$. Here it is the set of selected
indices that is prescribed. Other indices may happen to give the same values.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
