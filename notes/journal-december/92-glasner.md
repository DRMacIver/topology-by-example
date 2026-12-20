# J92, Glasner's question

## Search and attribution before drafting

Read proposal 22, J66 (the two questions in the final subsection and the
reference to the difference problem), the solution records for TBE-OP-0078,
0079, 0482 and 0050, the original question statements, Pavlov's two adapters,
his free quotient argument and Lucas Wiman's integer argument. 0078 and 0079
are the two follow-ups to J66. 0482 is already settled via Pavlov's equivalence
and 0078. 0050 already has a separate negative resolution. No new award or edit
of J66. Reviewed the disclosures in LICENSING, lean/Farhangi/README and #1139.

Checked GitHub upstream README and formalization.yaml at edd249e3a16cdc65c8fc4aa1650309e15cfd32ec
in Sohail-Farhangi/Lean-Certificates. Both the 16 December five-page research
note A monothetic Polish group answering Glasner's question and the formalization
are credited to OpenAI Codex (version not stated), with Sohail Farhangi the
responsible maintainer. No claim of reading the five-page manuscript. Checked
README and formalization.yaml at f1505581dfffdf5140bb9b40c9d9a3554d103c19
in Sohail-Farhangi/Extensions-of-Katznelsons-Question-and-a-hierarchy-of-recurrence-properties.
Sohail Farhangi is author/submitting contributor of that 16 December manuscript,
OpenAI Codex supplied the formal proofs (version unspecified). It includes
sources from the Alweiss–Farhangi v4 Nil-Bohr certificate (formalization.yaml
at 6f40ef0514a74dd320da9ba1a0d9baa77f3a9732, arXiv:2610.16605v4 metadata,
Ryan Alweiss and Sohail Farhangi, GPT-6). Checked Ryan Alweiss's AI notes
listing for the four-colour precursor, credited there to GPT-6.3 Astra
Persistent. Pavlov directed the GPT-6 port and applications and earlier
free quotient argument. MacIver directed the present additions.

Searched zbMATH Open, Crossref and OpenAlex for Glasner's problem, minimal
actions of Polish groups, monothetic minimally almost periodic groups, extreme
amenability, free actions and Bohr recurrence. OpenAlex returned 429 on three searches. Verified the
Glasner 1998 and Nguyen Van Thé 2019 bibliographic data and read Pestov's
zbMATH review of Glasner, Pestov arXiv:math/0512564v3 pp. 1–2 (Q1–3,
the integer version and difference-set argument) and Nguyen Van Thé
arXiv:1705.05739v2 abstract and introduction through Thm 1. Universal
minimal flow metrizability is stronger than metrizability of one test space.
OpenAlex and DataCite metadata also identify a 2026 Ji–Yang preprint,
DOI 10.13140/RG.2.2.19091.52009. Metadata lacks abstract, full text blocked
(403). No inference of its scope here. The search was not exhaustive.

## Informal proof settled before Lean edits

Use the two precise inputs of the cited finite construction, the continuous
real word theorem for simultaneous linear tests and the cyclic sphere theorem
in dimension four (complex). State the inputs in full. RealWord and
hit_simple explicitly include the former. The latter is Farhangi Lemma A.1
and its iterates. All inputs have proofs in the imported library. On two copies
of the unit quaternion sphere multiply the i-th vector by a weight in [0,1],
one weight 1. Apply the equivariant sphere map after normalization. Compactness
gives a uniform modulus for both inputs moving by almost the same scalar
rotation. With desired old order m and source order b, use the real word z
with scale T=bL, period N divisible by T. Form H(x)=exp(2πi(N/b)x)z(Nx).
Under t/N for |t|≤L the first factor rotates by t/b and z varies little. At
all test times s the first factor is unchanged and z rotates approximately by
1/b. Use two phases of the sphere (join of two circles) in H and the weighted
reduction, clamping the weights 2t and 2(1-t). Each collapsed coordinate has
weight zero, so the map P descends continuously. These bounds give one advance
of the iteration. Start order 4, F=id, L=1. With a the initial gap and
r_k=(a/2)2^-k require old and fresh errors after F at most r_k-r_{k+1}.
Use k+1 tests at tolerance r_k, replace F by F∘P and enlarge L to max(L,N).
The generator gap at stage n is ≥a/2+r_n and each test time s from stage k<n
moves any point to within 2(r_k-r_n) of the one-step image after F. Induct
using the two error bounds and increasing L. In the intersection of closures
of the tails of the translated periodic words these inequalities persist at
every coordinate with r_n omitted. Convergence of the selected powers to the
shift and their inverses to its inverse follows by compactness and the uniform
coordinate bound. Thus for each α:ℕ→ℝ/ℤ choose u_k in the k-th test set for
the initial k+1 coordinates. Then T^u_k→T and u_k α_j→0 for all j.

This property passes to every closed invariant subsystem, by taking images of
compacta and relatively open sets in each half of compact-open convergence.
Pick a minimal nonempty compact subsystem by Zorn (chains have nonempty
invariant intersection and every orbit closure is invariant). Complete the
powers of the restricted shift by closure in the homeomorphism group with
compact-open topology on both directions. Pairs are closed in C(X,X)^2 by
the composition identities. Hence the closure is Polish, abelian by density,
with continuous evaluation. Every nonidentity element moves every point,
since a point fixed by h has dense shift orbit, also fixed by h. The generator
remains nonidentity. The simultaneous property passes to this group G.

More generally for any such dense generator t with the simultaneous property,
χ(t) must be 1 by testing the constant argument of any continuous circle
character. For h in G and integers m, there is a single sequence v with t^v→h
and vα→mα coordinatewise. Indeed for h=t^r take m+(r-m)u, then pass from
powers to all h by closure of the graph in G×(ℝ/ℤ)^ℕ, sequential in the first
countable case. Test α_j=1/q to force v=m mod q eventually and deduce dense
powers of t^q, q>0. Hence t has infinite order. Pull back the group topology
along n↦t^n to ℤ. It is metrizable and the induced action is free and minimal.
Every continuous character of this ℤ is trivial by the same sequence test
at 1 (no extension theorem needed).

For the minimal system choose an open U with closure carried by T into an
open set disjoint from U, using regularity. Given x let A be its visits to U.
Compactness plus minimality gives a finite family of translates covering the
space, so A is syndetic. Along v with T^v→T and vα→mα the whole closure of U
is eventually carried off U, so v avoids A−A eventually. Thus the complement
is dense for the Bohr tests at every integer, with simultaneous convergence on
every prescribed countable family. This sharpens the needed failure at zero.


### Enlarging the elementary part of the proof

To isolate the arithmetic behind the real word, add a precise linear
specialization of the external Alweiss–Farhangi free phases input. For d
tests there is D, for any N and μ>0 one finds θ in the N-torus with norm
<μ, and for each d-tuple α there is a real subspace L of codimension ≤D
such that any open target meeting L modulo 1 admits a positive return nθ
with nα arbitrarily close to zero. Just use linear polynomials with signed
representatives in [-1/2,1/2], complexity ≤1. This is a cited input.
For targets meeting *all* these subspaces, insert one more test angle 1/Q
at tolerance <1/Q, guaranteeing divisibility by Q. The sets of test vectors
satisfied by each legal shift are open and cover the compact d-torus. A finite
subcover gives finitely many such shifts. The same θ works for every open
target, every positive modulus and every accuracy. For the real word, take
the open target of Farhangi Lemma 6.1, and θ so small that short integer
increments remain within a uniform continuity modulus. Choose shifts with
Q=2T. Round θ in a fine rational grid of denominator N divisible by T and
larger than every selected shift. Openness preserves all selected shifts
and the small norm. For the rational point a take any lift w to the reals.
Compose the phase line x↦xw modulo 1 with the sphere-valued torus map.
This has all the stated properties of the periodic function, by the shift
estimate on the open target.


### Converse improvement, settled before Lean edits

Lucas Wiman's Bohr argument, originally in
OpenProblems/Resolved/Opit2Ch38To55Part02 (section 011), with graph_lift
in Theorems/Consolidated/Glasner and exists_char_of_notMem in
Theorems/Consolidated/GeneralLayer012, gives the converse. The latter's
namespace is historical, both dependency modules are in the main theory.
Checked the original human and model headers. The separation lemma is
credited to Claude Fable 5.2 under Wiman in ed39159ed and edded6ef4. The Bohr and graph lemmas are by Codex
under Wiman (versions not recorded in those sections).

Allow G to be any topological group, K any compact abelian group, and
b:ℤ→K a homomorphism. Put L equal to the closure of the graph
n↦(t^n,b(n)) in G×K. If the powers of t are dense, projection of L on G
is onto since it is closed by compactness of K. When all characters of G
are trivial, L contains (g,1) for every g: take (g,k) over g, let H be the
vertical kernel and, if k is outside H, separate k from H by a character
of K (apply abelian Peter–Weyl to K/H). It descends to a character on G,
since points in each fibre differ vertically by H and projection is a
closed surjection. This contradicts triviality. Then divide by (1,k).
Consequently exponents with b(n) in any neighbourhood of 1 give dense
powers. For all countably many prescribed rotations at once take
K=ℕ→circle, b(n)_j=e(nα_j). In first countable G the point (t,1) is
a sequential limit, giving exactly the simultaneous property. Thus the
approximation hypothesis for a dense generator is equivalent to triviality
of all characters in the first countable case. This also identifies the
source of the stronger density conclusions. The two solution adapters retain their original names and types.


## Claim map for independent review

The paper invokes three results from the earlier recurrence project as
explicitly stated prior input, as well as standard results such as abelian
Peter–Weyl. The article proves all its own steps. The underlying library
contains the proofs of the three inputs and the separation theorem too.
The two manuscripts themselves were not available as primary texts. The
proof index, source declarations and imported proofs were used. The
exposition of the finite linear-test reduction uses ordinary compactness
of a finite torus. That reduction is proved separately, so does not rely
on an informal comparison with the stronger nilsystem test family used
inside the imported real word proof.

Notation for the map below. GS = TopologyByExample.GlasnerStudy, KG =
Katznelson.Glasner, KL = Katznelson.Glasner.Ladder, OPS =
TopologyByExample.OpenProblems.Solutions. The 89 names in paper.yaml
include the old OP bridges, public main-theory proofs under historical
namespaces, and the imported library's proofs. The web essay has the same claims as the
numbered items below. The theorem pages are associated by their exact
lean fields.

* Abstract, introduction, Thm 1.1 and §6. GS.free_polish includes
  CommGroup, IsTopologicalGroup, PolishSpace, Nontrivial, all continuous
  circle homomorphisms equal to 1, dense powers and GS.Simultaneous,
  dense powers of each positive integer power, a nonempty compact
  metrizable witness, joint continuity of evaluation, both action laws,
  all stabilizers trivial, dense integer orbits and dense group orbits.
  GS.Simultaneous.injective and GS.integer_topology handle the dense
  cyclic subgroup and its pulled back topology. GS.free_integers packages
  the induced action and both laws on ℤ. The main theorem explicitly
  constructs a stronger free action. KG.glasner is the original existence
  theorem with every point moved by the generator. It does not assert
  the entire action is free. KL.act_cont and KL.no_characters cover
  that original system. OPS.GlasnerApplications.op0079 and .op0078 are
  the exact question statements. OPS.GlasnerPestov.op0482 gives a second
  route via negation of 0078. Nguyen Van Thé's result is attributed
  historical context only. TBE-J-00066 was checked and not edited.
* Prop 2.1. GS.Simultaneous.trivial_characters by continuity, map_zpow,
  the circle parametrization and equality on a dense set. For the cyclic
  subgroup see also GS.integer_topology, which does not assume characters
  extend. GS.Simultaneous.translate is the explicit affine formula,
  GS.Simultaneous.interpolate the full countable target statement,
  GS.eventually_dvd_sub the finite test angle argument at arbitrary m.
  GS.Simultaneous.dense_pow and .injective give all positive powers and
  infinitude. Compare KL.simultaneous, the earlier one-angle version.
* Prop 2.2. GS.horizontal_section uses TopologyByExample.Glasner.graph_lift
  for the descent on a closed subgroup and OPS.TbeOp0898.exists_char_of_notMem
  via OPS.CompactAbelian.charsSeparate_of_compact on the Hausdorff quotient.
  Both names under OPS here are in Theorems/, with no OP module import.
  GS.closure_pairs handles arbitrary auxiliary compact abelian groups.
  GS.dense_return_powers gives the neighbourhood consequence, GS.simultaneous_iff
  the first countable converse via countably many rotations. Wiman credit
  checked directly at the original 8c15e880cac53d197a1868b257f7e599ca0c920c.
* §3 inputs. Katznelson.joinQ_sum, .joinQ_mul, .Spin.rot_join, .Spin.rot_add
  and .Spin.unit give the quaternion coordinates. Spin is a metric sphere
  in the real quaternions. Multiplicativity is used in spin_left, spin_right
  within KG.clock and KL.apart. (A) Katznelson.Sphere.cyclic_sphere and
  Katznelson.finite_sphere applied to Bool × Bool, with all integer powers.
  (B) Katznelson.FiniteRotation.torus_rotations, including the dimension
  inequality, codimension bound for arbitrary real planes and δ/2 error.
  (C) NilBohr.Alweiss.free_phases specialized by GS.linear_phases via
  the private linear_angles and NilBohr.Alweiss.one_coeff. Tolerances
  are strict using μ/2.
* Lemma 3.1 is GS.finite_rotation_tests. Q is arbitrary positive,
  θ is chosen before O,Q and η. The proof inserts 1/Q and uses
  NilBohr.Alweiss.multiple_of_short and finite subcover. Lemma 3.2 is
  the linear projection of Katznelson.Tower.real_word (take k=d+1),
  Katznelson.Tower.hit_simple in KG.signal. The real word itself gives
  positive times larger than T and smaller than N. The Signal structure
  weakens positivity to nonzero signed times, which suffices thereafter.
  Katznelson.FiniteRotation.grid_approx and close_grid preserve the finite
  constraints and give the periodic phase. The final additive line and
  estimates are the final half of real_word.
* Lemma 4.1. KG.stable_reducer, KG.smooth, KG.glue_cont, KG.glue_eq
  supply the normalized weighted reduction. The implementation factors
  normalization into max-norm followed by Euclidean normalization, giving
  the displayed formula. KG.slow_lift and KG.clock give the fast factor
  with T=bL. Katznelson.Sphere.flatten_cont, flatten_onto, flatten_fiber
  and flatten_shift cover the parametrization, poles and action on both
  phases. KG.glue and KG.bridge give the assertion including the uniform
  integer bounds. Iteration is KG.start, KG.sep_pos, KG.advance and
  KG.ladder. Lemma 4.2 uses KL.long, KL.apart and KL.held with KL.delta
  as the upper bound definition. No pointwise-dependent errors.
* §5. KL.move, KL.sample, KL.tail and KL.omegaSpace define exactly the
  shift, translates and intersection in the paper. KL.closed, KL.stable,
  KL.inhabited, KL.compactSpace and KL.transfer give the compact invariant
  space and transfer of all closed conditions. KL.gap, KL.near, KL.free
  give the inequalities and absence of a generator fixed point. Lemma 5.1
  uses KL.map_limit and KL.converge (including inverse q-u_k-1), and
  GS.exists_minimal up to the intermediate proof hs for the countable
  sequence. GS.restrict_powers and GS.restrict_simultaneous give the
  unchanged limits on invariant subspaces.
* §6. GS.minimal_subsystem by compactness and Zorn, GS.dense_orbits
  by the open-set definition of minimality. KG.graph_emb, KG.graph_closed,
  KG.aut_complete, KG.aut_group, KG.eval_cont are the two-sided
  compact-open construction. KG.hull_polish, KG.dense_powers,
  KG.hull_comm, KG.powers, GS.hull_simultaneous and GS.free_hull are
  the steps for the closure of the powers, giving freeness using evaluation
  at a point and density of its orbit. The Polish topology and integer
  topology conclusions are packaged as above.
* Thm 7.1. GS.syndetic_returns gives the construction at any moved
  point on any compact Hausdorff minimal system satisfying the simultaneous
  property. Its proof takes U=interior K and the visit set as actual
  witness. Katznelson.System.finite_cover gives syndeticity with translates
  by negative indices. GS.Simultaneous.translate with r=1, KG.aut_group,
  KG.graph_emb and ContinuousMap.tendsto_nhds_compactOpen give eventual
  avoidance of all differences. GS.bohr_dense_of_limits uses the exact
  iInf of induced character topologies in GS.integerBohr, definitionally
  the Bohr topology for the statement of 0050. GS.differences and
  GS.Syndetic use exactly its integer signs and finite set quantifier.
  GS.syndetic_example constructs the witness. Dense complement tests
  every neighbourhood at every centre, including zero. This is a direct
  dynamical proof, not the original independent finite-colouring solution
  of 0050.

## Verification and independent review

Promoted the six GlasnerStudy modules to the main theory. The existing
solution adapter uses the general horizontal section and dense powers
results. The catalogue checked all 89 public declarations including the
19 companion pages. The independent reader verified the hypotheses,
the order of the choices in the test lemma, the inverse limits and
action, the difference-set argument and the credit trail. We specified
the additive circle norm and monomial complexity, restricted the bridge
estimate to integer times and clarified when characters are trivial.
The reader checked the revised seven-page PDF. The two manuscripts
underlying the imported proofs were unavailable as primary texts.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
