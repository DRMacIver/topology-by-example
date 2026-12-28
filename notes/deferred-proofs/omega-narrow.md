# TBE-OP-3969. A direct obstruction to embedding an ω-narrow P-group

The precise catalogue question is
`OpenProblems.RecentProgress2.TkachenkoOmegaNarrowPGroupEmbedsInRFactorizablePGroup`.
The project literature audit points to Hernández and Tkachenko, CMUC 49 (2008)
677–692, Thm. 3.1 and Cors. 3.2–3.3, and Tkachenko, CMUC 42 (2001)
551–559, Thm. 2.4. These locators come from the audit. We use the known
negative answer and a direct coherent-sequence obstruction in place of the
completion and small-pseudocharacter results.

Every real continuous function on an R-factorizable P-group H has countable
range. In fact, it factors through a continuous homomorphism p into a
second-countable Hausdorff group. The kernel is open since the singleton
of the identity is Gδ. In an R-factorizable P-group, every U in the identity
filter contains an open kernel and admits a countable translate cover. To see
both facts, take a clopen neighborhood V inside U by regularity and P. Factor
its characteristic function as g ∘ q onto a second-countable group K. The
open kernel of q lies in V, and so does q⁻¹B for the open neighborhood B of
1 where g is nonzero. Countably many translates q(d)B cover K by Lindelöfness,
so the corresponding dU cover H. Apply this cover to ker p.

Reuse the project's coherent sequence e_a of finite-to-one functions on
[0,a), with a < ω₁. The functions are already total. Generate an abelian
subgroup G of ℤ^ω₁ by these functions. The kernels of restriction to [0,a)
give a Hausdorff group topology. Every such restriction has countable image
on G. The generators with index below a are countable, the remaining ones
give only countably many restrictions by coherence, and a countably generated
subgroup is countable. This proves ω-narrowness. Countably many initial
segments are bounded by one, so G is a P-group.

Suppose φ embeds G into an R-factorizable P-group H. For each a choose an
open subgroup U_a of H such that φ⁻¹ U_a is contained in the a-th kernel.
Call h in H good at a if there is x in G, finite-to-one on [0,a), with
h⁻¹ φ(x) in U_b for all b ≤ a. The condition is locally constant by the
open subgroup obtained by intersecting the U_b for b ≤ a. Every h fails
somewhere. Otherwise its witnesses x_a agree on common initial segments,
giving a global integer function by evaluating x_{t+1} at t. A fiber must
be infinite. A countably infinite subset of that fiber is bounded, contrary
to finite fibers on a sufficiently long initial segment.

The least failure of h is locally constant since each ordinal has countably
many predecessors and H is a P-space. Its range is unbounded since φ(e_a)
passes through a. Composing with an injection of ω₁ into ℝ contradicts the
countable-range assertion.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
