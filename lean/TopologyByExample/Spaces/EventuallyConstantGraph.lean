/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.Connectedness
public import Mathlib.Topology.MetricSpace.HausdorffAlexandroff
import Mathlib.Topology.Separation.Connected

/-!
# Eventually constant sequences in the Cantor set with the image of their limit

Let `C` be the Cantor set and let `f : C → [0, 1]` be a continuous surjection. The space consists
of the pairs `(x, f u)`, where `x : ω₁ → C` takes the value `u` at all but countably many ordinals.
It is a subspace of the product of `C ^ ω₁` with the interval.

Every countable subset lies in a compact set, the set `K α` of the pairs in which `x` is constant
from `α` on, and `K α` is a continuous image of a compact metrizable space. So the space is
sequentially compact. The coordinate `x` determines the point, so the space is totally separated.

Write `(x ⌢ u)_γ` for the sequence that agrees with `x` up to `γ` and has the value `u` afterwards.
The main lemma (`TopologyByExample.EventuallyConstantGraph.closure_inter_closure_nonempty`) says:
if `Q` is open, and for unboundedly many `γ` there are `u` and `v` with `f u = f v` such
that `P` contains `((x ⌢ u)_γ, f u)` and `Q` contains `((x ⌢ v)_γ, f v)`, then the closures of `P`
and `Q` meet. So for a clopen set `D` and all large `γ`, the set of the values `f u` with
`((x ⌢ u)_γ, f u)` in `D` is clopen in the interval. Hence `D` contains all these points or none,
and the space is not zero-dimensional. The same lemma gives two disjoint closed sets that cannot be
separated.

A second space has one more point `(x₀, t₀)`, where `x₀` is constant with value `u₀` and
`t₀ ≠ f u₀`. No clopen set separates that point from `(x₀, f u₀)`, but the space is totally
disconnected.

## Main statements

* `TopologyByExample.EventuallyConstantGraph`, `TopologyByExample.DoubledEventuallyConstantGraph`.
* `TopologyByExample.EventuallyConstantGraph.totallySeparatedSpace`, `not_zeroDimensionalSpace`.
* `TopologyByExample.DoubledEventuallyConstantGraph.totallyDisconnectedSpace`,
  `not_totallySeparatedSpace`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace EventuallyConstantGraph

/-- The Cantor set. -/
abbrev Cantor : Type := ℕ → Bool

/-- A continuous surjection from the Cantor set to the unit interval. -/
def f : Cantor → unitInterval :=
  (exists_nat_bool_continuous_surjective_of_compact unitInterval).choose

theorem continuous_f : Continuous f :=
  (exists_nat_bool_continuous_surjective_of_compact unitInterval).choose_spec.1

theorem surjective_f : Function.Surjective f :=
  (exists_nat_bool_continuous_surjective_of_compact unitInterval).choose_spec.2

/-- The map is not injective, since the Cantor set is not connected. -/
theorem exists_ne : ∃ u v : Cantor, u ≠ v ∧ f u = f v := by
  by_contra! h
  have hi : Function.Injective f := fun u v huv ↦ by
    by_contra hne
    exact h u v hne huv
  have he : IsHomeomorph f := by
    have hc := continuous_f.isClosedEmbedding hi
    exact (hc.isEmbedding.toHomeomorphOfSurjective surjective_f).isHomeomorph
  have : PreconnectedSpace Cantor :=
    by
    refine ⟨?_⟩
    rw [← he.homeomorph.symm.surjective.range_eq]
    exact isPreconnected_range he.homeomorph.symm.continuous
  exact zero_ne_one (α := unitInterval) (by
    obtain ⟨a, ha⟩ := surjective_f 0
    obtain ⟨b, hb⟩ := surjective_f 1
    rw [← ha, ← hb, (isPreconnected_univ (α := Cantor)).subsingleton (mem_univ a) (mem_univ b)])

/-- The ambient product. -/
abbrev Ambient : Type := (OmegaOne → Cantor) × unitInterval

/-- The pairs `(x, f u)` in which `x` has the value `u` after `α`. -/
def stage (α : OmegaOne) : Set Ambient := {p | ∃ u, p.2 = f u ∧ ∀ ξ, α < ξ → p.1 ξ = u}

/-- The pairs `(x, f u)` in which `x` has the value `u` at all but countably many ordinals. -/
def carrier : Set Ambient := {p | ∃ α, p ∈ stage α}

theorem stage_mono {α β : OmegaOne} (h : α ≤ β) : stage α ⊆ stage β :=
  fun _ ⟨u, hu, hp⟩ ↦ ⟨u, hu, fun ξ hξ ↦ hp ξ (h.trans_lt hξ)⟩

/-- The parametrisation of a stage by a compact metrizable space. -/
def param (α : OmegaOne) (z : (Iic α → Cantor) × Cantor) : Ambient :=
  (fun ξ ↦ if h : ξ ≤ α then z.1 ⟨ξ, h⟩ else z.2, f z.2)

theorem continuous_param (α : OmegaOne) : Continuous (param α) := by
  refine (continuous_pi fun ξ ↦ ?_).prodMk (continuous_f.comp continuous_snd)
  by_cases h : ξ ≤ α
  · simp only [h, dite_true]
    exact (continuous_apply (⟨ξ, h⟩ : Iic α)).comp continuous_fst
  · simpa only [h, dite_false] using continuous_snd

theorem range_param (α : OmegaOne) : range (param α) = stage α := by
  ext p
  constructor
  · rintro ⟨z, rfl⟩
    exact ⟨z.2, rfl, fun ξ hξ ↦ dite_eq_right hξ.not_ge⟩
  · rintro ⟨u, hu, hp⟩
    refine ⟨(fun ξ ↦ p.1 ξ, u), Prod.ext (funext fun ξ ↦ ?_) hu.symm⟩
    by_cases h : ξ ≤ α
    · exact dite_eq_left h
    · exact (dite_eq_right h).trans (hp ξ (not_le.1 h)).symm

theorem isCompact_stage (α : OmegaOne) : IsCompact (stage α) :=
  range_param α ▸ isCompact_range (continuous_param α)

theorem isSeqCompact_stage (α : OmegaOne) : IsSeqCompact (stage α) := by
  have : Countable (Iic α) := (OmegaOne.countable_Iic α).to_subtype
  rw [← range_param, ← image_univ]
  exact isSeqCompact_univ.image (continuous_param α).seqContinuous

/-! ### The space with finitely many extra points -/

/-- The space with a set of extra points. -/
abbrev Extended (E : Set Ambient) : Type := ↥(carrier ∪ E)

section Extended

variable {E : Set Ambient}

/-- Countable subsets have compact closure. -/
theorem omegaBounded (hE : E.Finite) (s : Set (Extended E)) (hs : s.Countable) :
    IsCompact (closure s) := by
  classical
  choose a ha using fun p : carrier ↦ p.property
  let b : Extended E → OmegaOne := fun p ↦ if h : p.val ∈ carrier then a ⟨p.val, h⟩ else ⊥
  obtain ⟨α, hα⟩ := OmegaOne.bddAbove_of_countable (hs.image b)
  have hc : IsCompact (stage α ∪ E) := (isCompact_stage α).union hE.isCompact
  have hc' : IsCompact (Subtype.val ⁻¹' (stage α ∪ E) : Set (Extended E)) := by
    refine IsInducing.subtypeVal.isCompact_preimage' hc ?_
    rw [Subtype.range_coe]
    exact union_subset_union_left _ fun p hp ↦ ⟨α, hp⟩
  refine hc'.of_isClosed_subset isClosed_closure (closure_minimal (fun p hp ↦ ?_) hc'.isClosed)
  rcases p.property with h | h
  · have hb : b p ≤ α := hα (mem_image_of_mem b hp)
    simp only [b, h, dite_true] at hb
    exact .inl (stage_mono hb (ha ⟨p.val, h⟩))
  · exact .inr h

theorem seqCompactSpace (hE : E.Finite) : SeqCompactSpace (Extended E) := by
  classical
  refine ⟨fun x _ ↦ ?_⟩
  choose a ha using fun p : carrier ↦ p.property
  let b : ℕ → OmegaOne := fun n ↦ if h : (x n).val ∈ carrier then a ⟨(x n).val, h⟩ else ⊥
  obtain ⟨α, hα⟩ := OmegaOne.bddAbove_of_countable (countable_range b)
  have hc : IsSeqCompact (stage α ∪ E) := by
    refine IsSeqCompact.union (isSeqCompact_stage α) ?_
    have : Finite E := hE
    have h := (isSeqCompact_univ (X := E)).image continuous_subtypeVal.seqContinuous
    rwa [image_univ, Subtype.range_coe] at h
  obtain ⟨p, hp, φ, hφ, hlim⟩ := hc (x := fun n ↦ (x n).val) fun n ↦ by
    rcases (x n).property with h | h
    · have hb : b n ≤ α := hα (mem_range_self n)
      simp only [b, h, dite_true] at hb
      exact .inl (stage_mono hb (ha ⟨(x n).val, h⟩))
    · exact .inr h
  exact ⟨⟨p, hp.imp (fun h ↦ ⟨α, h⟩) id⟩, trivial, φ, hφ, tendsto_subtype_rng.2 hlim⟩

/-- The sequence that agrees with `x` up to `γ` and has the value `u` afterwards. -/
def step (x : OmegaOne → Cantor) (γ : OmegaOne) (u : Cantor) : OmegaOne → Cantor :=
  fun ξ ↦ if ξ ≤ γ then x ξ else u

theorem step_mem (x : OmegaOne → Cantor) (γ : OmegaOne) (u : Cantor) :
    ((step x γ u, f u) : Ambient) ∈ carrier := ⟨γ, u, rfl, fun _ h ↦ ite_eq_right h.not_ge⟩

/-- The point given by a step sequence. -/
def pt (x : OmegaOne → Cantor) (γ : OmegaOne) (u : Cantor) : Extended E :=
  ⟨(step x γ u, f u), .inl (step_mem x γ u)⟩

theorem continuous_pt (x : OmegaOne → Cantor) (γ : OmegaOne) :
    Continuous (pt x γ : Cantor → Extended E) := by
  refine Continuous.subtype_mk ((continuous_pi fun ξ ↦ ?_).prodMk continuous_f) _
  by_cases h : ξ ≤ γ
  · simpa only [step, h, ite_true] using continuous_const
  · simp only [step, h, ite_false]
    exact continuous_id

/-- An open set that contains a point contains all points that agree with it on the ordinals up to
some countable ordinal and have the same second coordinate. -/
theorem exists_forall_mem {P : Set (Extended E)} (hP : IsOpen P) {p : Extended E} (hp : p ∈ P) :
    ∃ β, ∀ q : Extended E, q.val.2 = p.val.2 → (∀ ξ ≤ β, q.val.1 ξ = p.val.1 ξ) → q ∈ P := by
  obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.1 hP
  obtain ⟨A, hA, B, hB, hAB⟩ := mem_nhds_prod_iff.1 (hW.mem_nhds hp)
  rw [nhds_pi, Filter.mem_pi'] at hA
  obtain ⟨F, t, ht, hF⟩ := hA
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable F.countable_toSet
  refine ⟨β, fun q h2 h1 ↦ hAB ⟨hF fun ξ hξ ↦ ?_, ?_⟩⟩
  · rw [h1 ξ (hβ hξ)]
    exact mem_of_mem_nhds (ht ξ)
  · rw [h2]
    exact mem_of_mem_nhds hB

/-- If `Q` is open, and for unboundedly many `γ` there are `u` and `v` with `f u = f v`
such that `P` contains the point with tail `u` after `γ` and `Q` the point with tail `v` after `γ`,
then the closures of `P` and `Q` meet. -/
theorem closure_inter_closure_nonempty {P Q : Set (Extended E)} (hQ : IsOpen Q)
    (x : OmegaOne → Cantor)
    (h : ∀ α, ∃ γ, α ≤ γ ∧ ∃ u v, f u = f v ∧ pt x γ u ∈ P ∧ pt x γ v ∈ Q) :
    (closure P ∩ closure Q).Nonempty := by
  choose γ hγ u v huv hu hv using h
  choose β hβ using fun α ↦ exists_forall_mem hQ (hv α)
  -- the starting points of the construction
  let s : ℕ → OmegaOne := fun n ↦
    Nat.rec ⊥ (fun _ α ↦ Order.succ (max (γ α) (β α))) n
  have hs (n : ℕ) : s (n + 1) = Order.succ (max (γ (s n)) (β (s n))) := rfl
  have hγs (n : ℕ) : γ (s n) < s (n + 1) := (le_max_left _ _).trans_lt (Order.lt_succ _)
  have hβs (n : ℕ) : β (s n) < s (n + 1) := (le_max_right _ _).trans_lt (Order.lt_succ _)
  have hmono : StrictMono s := strictMono_nat_of_lt_succ fun n ↦ (hγ _).trans_lt (hγs n)
  -- the modified points of `Q`
  let y : ℕ → OmegaOne → Cantor := fun n ↦ step (step x (γ (s n)) (v (s n))) (s (n + 1)) (u (s n))
  have hyv (n : ℕ) : ((y n, f (u (s n))) : Ambient) ∈ carrier := step_mem _ _ _
  have hyQ (n : ℕ) : (⟨(y n, f (u (s n))), .inl (hyv n)⟩ : Extended E) ∈ Q :=
    hβ (s n) _ (huv (s n)) fun ξ hξ ↦ ite_eq_left (hξ.trans (hβs n).le)
  obtain ⟨w, -, φ, hφ, hw⟩ := isSeqCompact_univ (x := fun n ↦ u (s n)) fun _ ↦ mem_univ _
  obtain ⟨μ, hμ⟩ : ∃ μ, IsLUB (range s) μ :=
    ⟨_, isLUB_ciSup (OmegaOne.bddAbove_of_countable (countable_range s))⟩
  have hsμ (n : ℕ) : s n < μ := (hmono n.lt_succ_self).trans_le (hμ.1 (mem_range_self (n + 1)))
  -- the common limit
  let z : OmegaOne → Cantor := fun ξ ↦ if ξ < μ then x ξ else w
  have hz : ((z, f w) : Ambient) ∈ carrier := ⟨μ, w, rfl, fun ξ hξ ↦ ite_eq_right hξ.not_gt⟩
  have hev {ξ : OmegaOne} (hξ : ξ < μ) : ∀ᶠ n in atTop, ξ ≤ γ (s (φ n)) := by
    obtain ⟨_, ⟨m, rfl⟩, hm, -⟩ := hμ.exists_between hξ
    filter_upwards [eventually_ge_atTop m] with n hn
    exact hm.le.trans ((hmono.monotone (hn.trans (hφ.id_le n))).trans (hγ _))
  have hf : Tendsto (fun n ↦ f (u (s (φ n)))) atTop (𝓝 (f w)) :=
    (continuous_f.tendsto w).comp hw
  refine ⟨⟨(z, f w), .inl hz⟩, ?_, ?_⟩
  · refine mem_closure_of_tendsto (f := fun n ↦ pt x (γ (s (φ n))) (u (s (φ n)))) (b := atTop) ?_
      (.of_forall fun n ↦ hu _)
    refine tendsto_subtype_rng.2 ((tendsto_pi_nhds.2 fun ξ ↦ ?_).prodMk_nhds hf)
    by_cases hξ : ξ < μ
    · refine tendsto_const_nhds.congr' ?_
      filter_upwards [hev hξ] with n hn
      simp only [z, hξ, ite_true, step, hn]
    · have h (n : ℕ) : ¬ ξ ≤ γ (s (φ n)) := fun h ↦ hξ (h.trans_lt ((hγs _).trans (hsμ (φ n + 1))))
      simp only [z, hξ, ite_false, step, h]
      exact hw
  · refine mem_closure_of_tendsto
      (f := fun n ↦ (⟨(y (φ n), f (u (s (φ n)))), .inl (hyv _)⟩ : Extended E)) (b := atTop) ?_
      (.of_forall fun n ↦ hyQ _)
    refine tendsto_subtype_rng.2 ((tendsto_pi_nhds.2 fun ξ ↦ ?_).prodMk_nhds hf)
    by_cases hξ : ξ < μ
    · refine tendsto_const_nhds.congr' ?_
      filter_upwards [hev hξ] with n hn
      simp only [z, y, hξ, ite_true, step, hn, hn.trans (hγs _).le]
    · have h (n : ℕ) : ¬ ξ ≤ s (φ n + 1) := fun h ↦ hξ (h.trans_lt (hsμ (φ n + 1)))
      simp only [z, y, hξ, ite_false, step, h]
      exact hw

/-- A clopen set contains, for all large `γ`, all or none of the points that agree with a given
sequence up to `γ` and are constant afterwards. -/
theorem exists_forall_pt_mem_iff {D : Set (Extended E)} (hD : IsClopen D) (x : OmegaOne → Cantor) :
    ∃ α, ∀ γ, α ≤ γ → ∀ u v, pt x γ u ∈ D → pt x γ v ∈ D := by
  have key : ∃ α, ∀ γ, α ≤ γ → ∀ u v, f u = f v → pt x γ u ∈ D → pt x γ v ∈ D := by
    by_contra! h
    obtain ⟨p, hp, hp'⟩ := closure_inter_closure_nonempty hD.compl.isOpen x
      fun α ↦ by
        obtain ⟨γ, hγ, u, v, huv, hu, hv⟩ := h α
        exact ⟨γ, hγ, u, v, huv, hu, hv⟩
    rw [hD.isClosed.closure_eq] at hp
    rw [hD.compl.isClosed.closure_eq] at hp'
    exact hp' hp
  obtain ⟨α, hα⟩ := key
  refine ⟨α, fun γ hγ u v hu ↦ ?_⟩
  let A : Set Cantor := pt x γ ⁻¹' D
  have hA : IsClopen A := hD.preimage (continuous_pt x γ)
  have hc : IsClosed (f '' A) := continuous_f.isClosedMap _ hA.isClosed
  have hc' : IsClosed (f '' Aᶜ) := continuous_f.isClosedMap _ hA.compl.isClosed
  have he : f '' Aᶜ = (f '' A)ᶜ := by
    ext t
    constructor
    · rintro ⟨a, ha, rfl⟩ ⟨b, hb, hab⟩
      exact ha (hα γ hγ b a hab hb)
    · intro ht
      obtain ⟨a, rfl⟩ := surjective_f t
      exact ⟨a, fun h ↦ ht ⟨a, h, rfl⟩, rfl⟩
  have ho : IsClopen (f '' A) := ⟨hc, isClosed_compl_iff.1 (he ▸ hc')⟩
  have hu' : f v ∈ f '' A := by
    rw [ho.eq_univ ⟨f u, u, hu, rfl⟩]
    trivial
  obtain ⟨a, ha, hav⟩ := hu'
  exact hα γ hγ a v hav ha

/-- The points that agree with the constant sequence `w` up to a point and have the value `u`
afterwards, or are constant, with second coordinate `f u`. -/
def steps (w u : Cantor) : Set (Extended E) :=
  {p | p.val.2 = f u ∧ ∀ ξ, p.val.1 ξ = w ∨ p.val.1 ξ = u}

theorem isClosed_steps (w u : Cantor) : IsClosed (steps w u : Set (Extended E)) := by
  have h1 : Continuous fun p : Extended E ↦ p.val.2 := continuous_snd.comp continuous_subtypeVal
  have h2 (ξ : OmegaOne) : Continuous fun p : Extended E ↦ p.val.1 ξ :=
    (continuous_apply ξ).comp (continuous_fst.comp continuous_subtypeVal)
  simp only [steps, ofPred_and, ofPred_forall, ofPred_or]
  exact (isClosed_eq h1 continuous_const).inter (isClosed_iInter fun ξ ↦
    (isClosed_eq (h2 ξ) continuous_const).union (isClosed_eq (h2 ξ) continuous_const))

/-- If there is no extra point over the constant sequence `w`, the space is not normal. -/
theorem not_normalSpace {u v w : Cantor} (huv : u ≠ v) (hf : f u = f v) (hw : f w ≠ f u)
    (hE : ((fun _ ↦ w, f u) : Ambient) ∉ E) : ¬ NormalSpace (Extended E) := by
  intro _
  have hd : Disjoint (steps w u : Set (Extended E)) (steps w v) := by
    rw [disjoint_left]
    rintro ⟨⟨x, t⟩, hp⟩ ⟨ht, hx⟩ ⟨-, hx'⟩
    have hxw : x = fun _ ↦ w := funext fun ξ ↦ by
      rcases hx ξ with h | h
      · exact h
      · rcases hx' ξ with h' | h'
        · exact h'
        · exact (huv (h.symm.trans h')).elim
    change t = f u at ht
    subst hxw ht
    rcases hp with ⟨α, a, ha, hα⟩ | hp
    · exact hw ((congrArg f (hα _ (Order.lt_succ α))).trans ha.symm)
    · exact hE hp
  obtain ⟨P, Q, hP, hQ, hsP, hsQ, hPQ⟩ : ∃ P Q : Set (Extended E), IsOpen P ∧ IsOpen Q ∧
      steps w u ⊆ P ∧ steps w v ⊆ Q ∧ Disjoint (closure P) (closure Q) := by
    obtain ⟨P, hP, hsP, hPc⟩ := normal_exists_closure_subset (isClosed_steps w u)
      (isClosed_steps w v).isOpen_compl hd.subset_compl_right
    obtain ⟨Q, hQ, hsQ, hQc⟩ := normal_exists_closure_subset (isClosed_steps w v)
      isClosed_closure.isOpen_compl (subset_compl_comm.1 hPc)
    exact ⟨P, Q, hP, hQ, hsP, hsQ, (disjoint_left.2 fun _ h h' ↦ hQc h' h)⟩
  refine (closure_inter_closure_nonempty hQ (fun _ ↦ w) fun α ↦
    ⟨α, le_rfl, u, v, hf, hsP ⟨rfl, fun ξ ↦ ?_⟩, hsQ ⟨rfl, fun ξ ↦ ?_⟩⟩).ne_empty hPQ.inter_eq
  all_goals
    by_cases h : ξ ≤ α
    · exact .inl (ite_eq_left h)
    · exact .inr (ite_eq_right h)

/-- The point given by the constant sequence `u` is in the closure of the points that have the
value `u` up to some ordinal and another value `v` with `f v = f u` afterwards. -/
theorem mem_closure_range_pt {u v : Cantor} (hf : f u = f v) :
    pt (fun _ ↦ u) ⊥ u ∈ closure (range fun γ ↦ (pt (fun _ ↦ u) γ v : Extended E)) := by
  refine mem_closure_iff.2 fun P hP hu ↦ ?_
  obtain ⟨β, hβ⟩ := exists_forall_mem hP hu
  refine ⟨_, hβ (pt (fun _ ↦ u) β v) hf.symm fun ξ hξ ↦ ?_, β, rfl⟩
  change (if ξ ≤ β then u else v) = if ξ ≤ ⊥ then u else u
  rw [ite_eq_left hξ, ite_self]

/-- The space is not first countable. -/
theorem not_firstCountableTopology : ¬ FirstCountableTopology (Extended E) := by
  intro _
  obtain ⟨u, v, huv, hf⟩ := exists_ne
  obtain ⟨p, hp, hlim⟩ := mem_closure_iff_seq_limit.1 (mem_closure_range_pt (E := E) hf)
  choose γ hγ using hp
  obtain ⟨δ, hδ⟩ := OmegaOne.bddAbove_of_countable (countable_range γ)
  have h1 : Tendsto (fun n ↦ (p n).val.1 (Order.succ δ)) atTop
      (𝓝 ((pt (fun _ ↦ u) ⊥ u : Extended E).val.1 (Order.succ δ))) :=
    (((continuous_apply _).comp (continuous_fst.comp continuous_subtypeVal)).tendsto _).comp hlim
  have h2 (n : ℕ) : (p n).val.1 (Order.succ δ) = v := by
    rw [← hγ n]
    exact ite_eq_right ((hδ (mem_range_self n)).trans_lt (Order.lt_succ δ)).not_ge
  simp only [h2, pt, step, ite_self] at h1
  exact huv (tendsto_nhds_unique h1 tendsto_const_nhds)

/-- Two points over the same constant sequence are not separated by a clopen set, and no clopen
neighbourhood of a point `(u, f u)` is small. -/
theorem exists_pt_mem {D : Set (Extended E)} (hD : IsClopen D) {u v : Cantor}
    (hu : pt (fun _ ↦ u) ⊥ u ∈ D) (β : OmegaOne) : ∃ γ, β ≤ γ ∧ pt (fun _ ↦ u) γ v ∈ D := by
  obtain ⟨α, hα⟩ := exists_forall_pt_mem_iff hD fun _ ↦ u
  refine ⟨max α β, le_max_right _ _, hα _ (le_max_left _ _) u v ?_⟩
  convert hu using 1
  exact Subtype.ext (Prod.ext (funext fun ξ ↦ (ite_self u).trans (ite_self u).symm) rfl)

/-- The space is not zero-dimensional. -/
theorem not_zeroDimensionalSpace : ¬ ZeroDimensionalSpace (Extended E) := by
  intro h
  obtain ⟨u, hu⟩ := surjective_f 0
  obtain ⟨v, hv⟩ := surjective_f 1
  have ho : IsOpen {p : Extended E | p.val.2 ≠ f v} :=
    isClosed_singleton.isOpen_compl.preimage (continuous_snd.comp continuous_subtypeVal)
  obtain ⟨D, hD, hDu, hDs⟩ := (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.1
    h).exists_subset_of_mem_open (a := pt (fun _ ↦ u) ⊥ u)
      (show f u ≠ f v by rw [hu, hv]; exact zero_ne_one) ho
  obtain ⟨γ, -, hγ⟩ := exists_pt_mem (v := v) hD hDu ⊥
  exact hDs hγ rfl

/-- The space is not weakly locally compact if it is totally disconnected. -/
theorem not_weaklyLocallyCompactSpace [TotallyDisconnectedSpace (Extended E)] :
    ¬ WeaklyLocallyCompactSpace (Extended E) := by
  intro _
  exact not_zeroDimensionalSpace (E := E) inferInstance

/-- The value that a sequence takes from some ordinal on is unique. -/
theorem snd_eq_of_fst_eq {p q : Ambient} (hp : p ∈ carrier) (hq : q ∈ carrier) (h : p.1 = q.1) :
    p.2 = q.2 := by
  obtain ⟨α, u, hu, hα⟩ := hp
  obtain ⟨β, v, hv, hβ⟩ := hq
  have h1 := hα (Order.succ (max α β)) ((le_max_left _ _).trans_lt (Order.lt_succ _))
  have h2 := hβ (Order.succ (max α β)) ((le_max_right _ _).trans_lt (Order.lt_succ _))
  rw [hu, hv, ← h1, ← h2, h]

/-- With finitely many extra points, the space is totally disconnected. -/
theorem totallyDisconnectedSpace (hE : E.Finite) : TotallyDisconnectedSpace (Extended E) := by
  refine ⟨fun t _ ht ↦ ?_⟩
  by_contra hne
  rw [not_subsingleton_iff] at hne
  have hinf := ht.infinite_of_nontrivial hne
  obtain ⟨a, ha⟩ := hne.nonempty
  have h1 : (fun p : Extended E ↦ p.val.1) '' t ⊆ {a.val.1} := fun x hx ↦
    (ht.image _ (continuous_fst.comp continuous_subtypeVal).continuousOn).subsingleton hx
      ⟨a, ha, rfl⟩
  have hc : ({p ∈ t | p.val ∈ carrier}).Subsingleton := fun p hp q hq ↦ by
    have h : p.val.1 = q.val.1 := (h1 ⟨p, hp.1, rfl⟩).trans (h1 ⟨q, hq.1, rfl⟩).symm
    exact Subtype.ext (Prod.ext h (snd_eq_of_fst_eq hp.2 hq.2 h))
  refine hinf ((hc.finite.union (hE.preimage Subtype.val_injective.injOn)).subset fun p hp ↦ ?_)
  exact p.property.imp (fun h ↦ ⟨hp, h⟩) id

/-- With finitely many extra points, the space is not separable, unless it is normal. -/
theorem not_separableSpace (hE : E.Finite) (hn : ¬ NormalSpace (Extended E)) :
    ¬ SeparableSpace (Extended E) := fun _ ↦
  have := compactSpace_of_separableSpace_of_omegaBounded (omegaBounded hE)
  hn inferInstance

end Extended

end EventuallyConstantGraph

/-- The space of the pairs `(x, f u)`, where `x : ω₁ → C` has the value `u` at all but countably
many ordinals. -/
abbrev EventuallyConstantGraph : Type := EventuallyConstantGraph.Extended ∅

namespace EventuallyConstantGraph

instance instNonempty : Nonempty EventuallyConstantGraph := ⟨pt (fun _ _ ↦ false) ⊥ fun _ ↦ false⟩

instance instSeqCompactSpace : SeqCompactSpace EventuallyConstantGraph :=
  seqCompactSpace finite_empty

/-- The space is totally separated, since the first coordinate determines the point. -/
theorem totallySeparatedSpace : TotallySeparatedSpace EventuallyConstantGraph := by
  refine totallySeparatedSpace_of_injective (f := fun p : EventuallyConstantGraph ↦ p.val.1)
    (continuous_fst.comp continuous_subtypeVal) fun p q h ↦ ?_
  exact Subtype.ext (Prod.ext h (snd_eq_of_fst_eq (p.property.resolve_right id)
    (q.property.resolve_right id) h))

/-- The space is not normal. -/
theorem not_normalSpace' : ¬ NormalSpace EventuallyConstantGraph := by
  obtain ⟨u, v, huv, hf⟩ := exists_ne
  obtain ⟨t, ht⟩ := _root_.exists_ne (f u)
  obtain ⟨w, rfl⟩ := surjective_f t
  exact not_normalSpace huv hf ht id

/-- The space is not separable. -/
theorem not_separableSpace' : ¬ SeparableSpace EventuallyConstantGraph :=
  not_separableSpace finite_empty not_normalSpace'

/-- The space is not weakly locally compact. -/
theorem not_weaklyLocallyCompactSpace' : ¬ WeaklyLocallyCompactSpace EventuallyConstantGraph :=
  have := totallyDisconnectedSpace finite_empty
  not_weaklyLocallyCompactSpace

end EventuallyConstantGraph

namespace DoubledEventuallyConstantGraph

open EventuallyConstantGraph

/-- The value of the constant sequence with two points over it. -/
def base : Cantor := (surjective_f 0).choose

/-- A point of the Cantor set with image `1`. -/
def other : Cantor := (surjective_f 1).choose

theorem f_base : f base = 0 := (surjective_f 0).choose_spec

theorem f_other : f other = 1 := (surjective_f 1).choose_spec

/-- The extra point. -/
def extra : Ambient := (fun _ ↦ base, f other)

end DoubledEventuallyConstantGraph

/-- The space `TopologyByExample.EventuallyConstantGraph` with a second point over one of the
constant sequences. -/
abbrev DoubledEventuallyConstantGraph : Type :=
  EventuallyConstantGraph.Extended {DoubledEventuallyConstantGraph.extra}

namespace DoubledEventuallyConstantGraph

open EventuallyConstantGraph

instance instNonempty : Nonempty DoubledEventuallyConstantGraph := ⟨⟨extra, .inr rfl⟩⟩

instance instSeqCompactSpace : SeqCompactSpace DoubledEventuallyConstantGraph :=
  seqCompactSpace (finite_singleton _)

/-- The space is totally disconnected. -/
instance instTotallyDisconnectedSpace : TotallyDisconnectedSpace DoubledEventuallyConstantGraph :=
  totallyDisconnectedSpace (finite_singleton _)

/-- The two points over one constant sequence are not separated by a clopen set. -/
theorem not_totallySeparatedSpace : ¬ TotallySeparatedSpace DoubledEventuallyConstantGraph := by
  intro _
  have hne : (pt (fun _ ↦ base) ⊥ base : DoubledEventuallyConstantGraph) ≠ ⟨extra, .inr rfl⟩ :=
    fun h ↦ by
      have h' : f base = f other := congrArg (fun p ↦ p.val.2) h
      rw [f_base, f_other] at h'
      exact zero_ne_one h'
  obtain ⟨D, hD, hu, hq⟩ := exists_isClopen_of_totally_separated hne
  obtain ⟨β, hβ⟩ := exists_forall_mem hD.compl.isOpen hq
  obtain ⟨γ, hγ, hmem⟩ := exists_pt_mem (v := other) hD hu β
  exact hβ (pt (fun _ ↦ base) γ other) rfl (fun ξ hξ ↦ ite_eq_left (hξ.trans hγ)) hmem

/-- The space is not normal. -/
theorem not_normalSpace : ¬ NormalSpace DoubledEventuallyConstantGraph := by
  obtain ⟨u, v, huv, hf⟩ := exists_ne
  obtain ⟨t, ht⟩ : ∃ t : unitInterval, t ≠ f u ∧ t ≠ 0 := by
    by_cases h : f u = 1
    · refine ⟨⟨1 / 2, by norm_num, by norm_num⟩, ?_, ?_⟩
      · rw [h]
        exact fun h ↦ by simpa using congrArg Subtype.val h
      · exact fun h ↦ by simpa using congrArg Subtype.val h
    · exact ⟨1, Ne.symm h, one_ne_zero⟩
  obtain ⟨w, rfl⟩ := surjective_f t
  refine EventuallyConstantGraph.not_normalSpace huv hf ht.1 fun h ↦ ht.2 ?_
  have h' : w = base := congrFun (congrArg Prod.fst h) ⊥
  rw [h', f_base]

/-- The space is not separable. -/
theorem not_separableSpace : ¬ SeparableSpace DoubledEventuallyConstantGraph :=
  EventuallyConstantGraph.not_separableSpace (finite_singleton _) not_normalSpace

end DoubledEventuallyConstantGraph

end TopologyByExample
