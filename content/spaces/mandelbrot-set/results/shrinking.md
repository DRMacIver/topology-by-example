---
name: 'Shrinking of nested copies'
status: lean
lean: TopologyByExample.tendsto_diam_mandelbrot_copies
order: 4
references:
  - {source: jaswal-mandelbrot-locally-connected, locator: 'whole preprint', note: 'Preprint with the original argument for local connectivity; not checked directly'}
  - {source: jaswal-primitive-copies, locator: 'whole preprint', note: 'Preprint with the primitive copy estimates; not checked directly'}
  - {source: jaswal-satellite-parameters, locator: 'whole preprint', note: 'Preprint with the satellite estimates; not checked directly'}
  - {source: mlc-audit, locator: 'F 1.1 and F 4.3', note: 'The case division for local connectivity in the audit of Manvir Jaswal’s papers'}
  - {source: kurik-mandelbrot, locator: 'Main, Shrink, LyTop2 and BdE', note: 'Tuning estimates, puzzle results and the wave argument for bounded satellite type'}
---
## Statement

A *tuning* is the homeomorphism of $M$ onto a little copy of $M$ given by quadratic
renormalisation. Use the prime tunings $\tau_i$, those for the maximal proper copies.
For every infinite sequence $i_0,i_1,\ldots$ of these tunings, the sets
$$
M_n=(\tau_{i_0}\circ\cdots\circ\tau_{i_{n-1}})(M)
$$
satisfy $\operatorname{diam} M_n\to0$.

## Proof

The proof takes three analytic results as given, namely the primitive copy estimate,
the satellite estimates and the rigidity of satellite towers of bounded type. It shows
how they combine.

The sets $M_n$ are nonempty, compact and nested. It suffices to find arbitrarily small
members, or equivalently to prove that the intersection has at most one point. Indeed, if
the diameters stay above $\varepsilon>0$, the compact sets of pairs in $M_n^2$ at distance
at least $\varepsilon$ are nested and have a common pair.

The *main component* of a copy is the image of the component of $0$ in the interior
of $M$. Write $s_n$ for its conformal radius at its centre, the modulus of the derivative
at $0$ of a conformal map from the unit disc onto the component taking $0$ to the centre.
The centres are the images of $0$ under the respective compositions. These components
are pairwise disjoint and bounded in the disc of radius $2$. The Koebe quarter theorem
gives a disc of radius $s_n/4$ in each. Hence $s_n\to0$.

*Infinitely many primitive steps.* A *satellite* step gives a component attached to its
parent at the root of the new copy. The other steps are *primitive*. The primitive copy
estimate gives $\operatorname{diam}M_{n+1}\le 2C s_{n+1}$ at each primitive step, with
one constant allowing all preceding steps. This gives the required subsequence.

*An eventual tail of satellites.* Remove a fixed initial word so that every remaining
step is satellite. It suffices to prove shrinking for the new sequence starting at $M$.
The omitted composition is uniformly continuous on the compact set $M$ and takes these
copies back to the original ones. Renumber the tail starting at zero. Write $p_n$ for the
relative period, the ratio of the periods after and before step $n$.

If the $p_n$ are bounded, any two common points give satellite towers of bounded type
with the same copies at every level. The bounded satellite rigidity theorem, obtained
by the wave estimates for such towers, identifies the two parameters.

If the $p_n$ are unbounded, take arbitrarily late strict records $p=p_n$ above the
threshold in the satellite estimates. Let $t_n$ denote the signed rotation number of
the attachment in turns. For a fixed $0<\theta<1$ the estimates give two alternatives.

* If $p_{n-1}<p^\theta$ or $|t_n|>p^{-\theta}$, the copy lies within
  $p^{-1/5}s_n$ of its root.
* Otherwise its diameter is at most $C s_n/\lfloor p^{\theta/2}\rfloor$.

Both bounds on the diameter tend to zero along the records, since $s_n\to0$.
This treats every infinite sequence. $\blacksquare$
