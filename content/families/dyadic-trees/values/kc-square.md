---
property: kc-square
value: true
when: [ultra]
status: lean
lean: instance
lean_proof: 'by obtain ⟨G, rfl⟩ := h_ultra; infer_instance'
---
Give each word its first label, assigning label zero to the empty word.
For $A\notin\mathcal F$, points with labels in $A$ have no accumulation
point off the tip. Indeed, at an ordinary point $x$ take $x$ together
with all ordinary points labelled outside $A$. This is open since
$\mathbb N\setminus A\in\mathcal F$.

Let $K$ be compact and miss the tip. Only finitely many points of
$K$ can have labels in any such $A$. If infinitely many labels
occurred in $K$, split them into two infinite sets. At least one
would lie outside the ultrafilter, a contradiction. The finite set
of labels occurring in $K$ itself lies outside the free ultrafilter,
so $K$ is finite.

Now let $K$ be any compact set. Each $K\setminus T_N$ is compact and
therefore finite. At each ordinary point $(s,n)$ choose $N$ with
$n\ge c_N(s)+2$. The points $(t,m)$ with $m\ge c_N(t)+2$ form an
open neighbourhood disjoint from $T_N$, by the cutoff recursion.
Deleting finitely many points gives a neighbourhood meeting $K$ at
most at $(s,n)$, since [singletons are closed](t1.md).

Thus every ordinary point in $K$ is isolated in $K$, and every
ordinary point outside $K$ misses its closure. If $K$ omits $p$ it
is finite, hence closed also in that case. Since the isolated points
of $K$ have clopen singletons and at most one point is left over,
$K$ is Hausdorff. The [compact subspace criterion](../../../properties/kc-square.md)
now applies. $\blacksquare$
