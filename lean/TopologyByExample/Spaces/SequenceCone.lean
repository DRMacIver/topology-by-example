/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.CoherentTotallyDisconnected
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.TinyBundle039
public import TopologyByExample.Theorems.UniformConeCompact

/-!
# A convergent sequence attached to the cone over the ultrafilters

At height one in the uniform cone over the Stone–Čech compactification of ℕ,
let the principal points converge to a new point. This gives unique sequential
limits and closed retracts. The compact cone and the compact convergent sequence
have noncompact intersection.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.SequenceCone

/-- The original compact cone. -/
abbrev Cone := UniformCone (Ultrafilter ℕ)

/-- The cone with one additional limit point. -/
def Space := Option Cone

/-- The new point. -/
def limit : Space := none

/-- Inclusion of the cone. -/
def body (x : Cone) : Space := some x

/-- The principal ultrafilters at height one. -/
def sequence (n : ℕ) : Space := body (UniformCone.base (pure n))

instance : Nonempty Space := ⟨limit⟩

instance : Nontrivial Space := ⟨limit, sequence 0, by intro h; cases h⟩

instance : TopologicalSpace Space where
  IsOpen U := IsOpen (body ⁻¹' U) ∧ (limit ∈ U → ∀ᶠ n in atTop, sequence n ∈ U)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ Eventually.of_forall fun _ ↦ trivial⟩
  isOpen_inter _ _ h h' := ⟨h.1.inter h'.1, fun hp ↦ (h.2 hp.1).and (h'.2 hp.2)⟩
  isOpen_sUnion S h := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h U hu).1
    · rintro ⟨U, hu, hp⟩
      exact ((h U hu).2 hp).mono fun _ hn ↦ mem_sUnion_of_mem hn hu

/-- The added point is a limit of the principal points at height one. -/
theorem tendsto_sequence : Tendsto sequence atTop (𝓝 limit) :=
  tendsto_nhds.mpr fun _ ho hx ↦ ho.2 hx

/-- The original cone has its original topology as an open subspace. -/
theorem embedding_body : IsOpenEmbedding body := by
  have hi : Function.Injective body := Option.some_injective _
  refine .of_continuous_injective_isOpenMap (continuous_def.mpr fun _ h ↦ h.1) hi ?_
  intro U hu
  refine ⟨by rwa [hi.preimage_image], ?_⟩
  rintro ⟨x, _, hx⟩
  cases hx

private theorem compact_body : IsCompact (range body) := by
  have : CompactSpace Cone := UniformCone.compactSpace
  exact isCompact_range embedding_body.continuous

instance : CompactSpace Space := by
  have he : insert limit (range body) = univ := by
    apply eq_univ_of_forall
    rintro (_ | x)
    · exact Or.inl rfl
    · exact Or.inr ⟨x, rfl⟩
  exact ⟨he ▸ compact_body.insert limit⟩

private theorem pure_open : IsOpenEmbedding (pure : ℕ → Ultrafilter ℕ) := by
  refine .of_continuous_injective_isOpenMap continuous_of_discreteTopology
    Ultrafilter.pure_injective fun U _ ↦ isOpen_iff_forall_mem_open.mpr ?_
  rintro _ ⟨n, hn, rfl⟩
  refine ⟨_, ?_, ultrafilter_isOpen_basic {n}, Ultrafilter.mem_pure.mpr rfl⟩
  intro a ha
  obtain ⟨m, hm, he⟩ := Ultrafilter.eq_pure_of_finite_mem (finite_singleton n) ha
  exact ⟨m, mem_singleton_iff.mp hm ▸ hn, he.symm⟩

private def chart : Ultrafilter ℕ × ConeHeight → Space := body ∘ UniformCone.of

private theorem chart_open : IsOpenEmbedding chart :=
  embedding_body.comp UniformCone.isOpenEmbedding_of

private def arms (B : Set (Ultrafilter ℕ)) : Set Space := chart '' (B ×ˢ univ)

private theorem open_arms {B : Set (Ultrafilter ℕ)} (h : IsOpen B) : IsOpen (arms B) :=
  chart_open.isOpenMap _ (h.prod isOpen_univ)

private theorem insert_open {B : Set (Ultrafilter ℕ)} (h : IsOpen B)
    (hb : ∀ᶠ n : ℕ in atTop, pure n ∈ B) : IsOpen (insert limit (arms B)) := by
  refine ⟨?_, fun _ ↦ hb.mono fun n hn ↦ Or.inr
    ⟨(pure n, ⟨1, zero_lt_one, le_rfl⟩), ⟨hn, trivial⟩, rfl⟩⟩
  have he : body ⁻¹' insert limit (arms B) = body ⁻¹' arms B := by
    ext x
    exact or_iff_right (Option.some_ne_none x)
  rw [he]
  exact (open_arms h).preimage embedding_body.continuous

private theorem omit_arm (a : Ultrafilter ℕ) : IsOpen (insert limit (arms {a}ᶜ)) := by
  apply insert_open isOpen_compl_singleton
  have h := (finite_singleton a).preimage Ultrafilter.pure_injective.injOn
  rw [← Nat.cofinite_eq_atTop]
  exact h.eventually_cofinite_notMem

private def height : Space → ℝ
  | none => 1
  | some x => UniformCone.height x

private theorem continuous_height : Continuous height := by
  refine continuous_def.mpr fun U hu ↦
    ⟨hu.preimage UniformCone.continuous_height, fun hp ↦ Eventually.of_forall fun _ ↦ ?_⟩
  exact hp

private def index : Space → Ultrafilter ℕ
  | some (some (a, _)) => a
  | _ => pure 0

private theorem incompatible {u : ℕ → Space} {x : Cone} (hp : Tendsto u atTop (𝓝 limit))
    (hx : Tendsto u atTop (𝓝 (body x))) : False := by
  rcases x with _ | ⟨a, t⟩
  · exact one_ne_zero (α := ℝ) (tendsto_nhds_unique
      ((continuous_height.tendsto _).comp hp) ((continuous_height.tendsto _).comp hx))
  have hi : ContinuousAt index (chart (a, t)) :=
    chart_open.continuousAt_iff.mp continuous_fst.continuousAt
  have : ExtremallyDisconnected (Ultrafilter ℕ) := StoneCechNaturals.extremallyDisconnected
  have : SequentiallyDiscreteSpace (Ultrafilter ℕ) :=
    SequentiallyDiscreteSpace.of_extremallyDisconnected
  have he := SequentiallyDiscreteSpace.eventually_eq_of_tendsto (index ∘ u) a (hi.tendsto.comp hx)
  obtain ⟨n, hn, hn', hn''⟩ := (he.and ((hp.eventually ((omit_arm a).mem_nhds
    (mem_insert _ _))).and (hx.eventually (embedding_body.isOpen_range.mem_nhds
      (mem_range_self _))))).exists
  rcases hn' with h | ⟨⟨b, s⟩, hb, heq⟩
  · obtain ⟨z, hz⟩ := hn''
    exact Option.some_ne_none z (hz.trans h)
  · rw [Function.comp_apply, ← heq] at hn
    exact hb.1 hn

private def read : Space → Cone
  | none => UniformCone.apex
  | some x => x

private theorem read_cont (x : Cone) : ContinuousAt read (body x) :=
  embedding_body.continuousAt_iff.mp continuous_id.continuousAt

/-- A sequence cannot approach both the extra point and a point of the cone. -/
instance : UniqueSequentialLimitsSpace Space where
  eq_of_tendsto {u x y} hx hy := by
    cases x <;> cases y
    · rfl
    · exact (incompatible hx hy).elim
    · exact (incompatible hy hx).elim
    · exact congrArg body (tendsto_nhds_unique ((read_cont _).tendsto.comp hx)
        ((read_cont _).tendsto.comp hy))

instance : T1Space Space := t1Space_of_uniqueSequentialLimitsSpace

/-- The cone and the convergent sequence are compact with infinite discrete intersection. -/
theorem not_coherent : ¬CoherentSpace Space := by
  intro h
  have hc := h.isCompact_inter _ _ compact_body (CoherentTotallyDisconnected.isSaturated_of_t1 _)
    tendsto_sequence.isCompact_insert_range (CoherentTotallyDisconnected.isSaturated_of_t1 _)
  have he : range body ∩ insert limit (range sequence) = range sequence := by
    ext x
    constructor
    · rintro ⟨⟨z, rfl⟩, hz | hz⟩
      · cases hz
      · exact hz
    · rintro ⟨n, rfl⟩
      exact ⟨mem_range_self _, Or.inr (mem_range_self _)⟩
  have hs : IsEmbedding sequence := embedding_body.isEmbedding.comp
    (UniformCone.isEmbedding_base.comp pure_open.isEmbedding)
  rw [he, ← image_univ, ← hs.isCompact_iff, isCompact_iff_finite] at hc
  exact Set.infinite_univ hc

private def principal : Set Space :=
  insert limit (arms (range (pure : ℕ → Ultrafilter ℕ)))

private theorem principal_open : IsOpen principal :=
  insert_open pure_open.isOpen_range (Eventually.of_forall mem_range_self)

private theorem open_arm (n : ℕ) : IsOpen (arms {pure n}) := by
  apply open_arms
  simpa using pure_open.isOpenMap _ (isOpen_discrete ({n} : Set ℕ))

private theorem compact_tests_t2 : T2Space (insert limit (range sequence) : Set Space) := by
  let S := insert limit (range sequence)
  have ho (x : S) (hx : x.val ≠ limit) : IsOpen ({x} : Set S) := by
    obtain ⟨n, hn⟩ := (show x.val = limit ∨ x.val ∈ range sequence from x.property).resolve_left hx
    have he : {x} = (Subtype.val : S → Space) ⁻¹' arms {pure n} := by
      ext y
      constructor
      · rintro rfl
        exact ⟨(pure n, ⟨1, zero_lt_one, le_rfl⟩), ⟨rfl, trivial⟩, hn⟩
      rintro ⟨⟨a, t⟩, ha, hy⟩
      apply Subtype.ext
      rcases y.property with h | ⟨m, hm⟩
      · cases hy.trans h
      have heq : (a,t) = (pure m, ⟨1, zero_lt_one, le_rfl⟩) := chart_open.injective
        (hy.trans hm.symm)
      have hmn : m = n :=
        Ultrafilter.pure_injective ((congrArg Prod.fst heq).symm.trans ha.1)
      exact hm.symm.trans (hmn ▸ hn)
    rw [he]
    exact (open_arm n).preimage continuous_subtypeVal
  constructor
  intro x y hne
  by_cases h : x.val = limit
  · have h' : y.val ≠ limit := fun h' ↦ hne (Subtype.ext (h.trans h'.symm))
    exact ⟨_, _, isOpen_compl_singleton, ho y h', hne, rfl, disjoint_compl_left⟩
  exact ⟨_, _, ho x h, isOpen_compl_singleton, rfl, hne.symm, disjoint_compl_right⟩

/-- The cone and the convergent sequence detect closed sets. -/
theorem kThree : CompactTests.KThree Space where
  out A h := by
    have hc := h _ compact_body embedding_body.isEmbedding.toHomeomorph.t2Space
    refine ⟨(hc.preimage embedding_body.isEmbedding.toHomeomorph.continuous).isOpen_compl, ?_⟩
    intro hp
    let S := insert limit (range sequence)
    have hs := h S tendsto_sequence.isCompact_insert_range compact_tests_t2
    have ht : Tendsto (fun n ↦ (⟨sequence n, Or.inr (mem_range_self n)⟩ : S)) atTop
        (𝓝 (⟨limit, Or.inl rfl⟩ : S)) := tendsto_subtype_rng.mpr tendsto_sequence
    exact ht.eventually (hs.isOpen_compl.mem_nhds hp)

private theorem principal_component {D : Set Space} (hd : IsPreconnected D)
    (hs : D ⊆ principal) (hp : limit ∈ D) : D ⊆ {limit} := by
  intro x hx
  rcases hs hx with h | ⟨⟨a, t⟩, ⟨⟨n, rfl⟩, _⟩, rfl⟩
  · exact h
  let U := insert limit (arms {pure n}ᶜ)
  let V := arms {pure n}
  have hv : IsOpen V := open_arm n
  have huv : Disjoint U V := by
    apply disjoint_left.mpr
    rintro _ (h | ⟨q, hq, h⟩) ⟨r, hr, rfl⟩
    · cases h
    · exact hq.1 ((chart_open.injective h).symm ▸ hr).1
  have hcov : D ⊆ U ∪ V := by
    intro y hy
    rcases hs hy with h | ⟨q, _, rfl⟩
    · exact Or.inl (Or.inl h)
    by_cases h : q.1 = pure n
    · exact Or.inr ⟨q, ⟨h, trivial⟩, rfl⟩
    · exact Or.inl (Or.inr ⟨q, ⟨h, trivial⟩, rfl⟩)
  have hsub := hd.subset_left_of_subset_union (omit_arm (pure n)) hv huv hcov
    ⟨limit, hp, Or.inl rfl⟩
  exact (disjoint_left.mp huv (hsub hx) ⟨(pure n, t), ⟨rfl, trivial⟩, rfl⟩).elim

/-- The added point forms a path component by itself. -/
theorem path_from_limit {x : Space} (h : Joined limit x) : x = limit := by
  obtain ⟨γ⟩ := h
  have : LocallyConnectedSpace I := locallyConnectedSpace_of_orderTopology
  have hc : IsClopen (γ ⁻¹' {limit}) := by
    refine ⟨isClosed_singleton.preimage γ.continuous, isOpen_iff_mem_nhds.mpr ?_⟩
    intro t ht
    have he : γ t = limit := ht
    have hw : γ ⁻¹' principal ∈ 𝓝 t :=
      (principal_open.preimage γ.continuous).mem_nhds (Or.inl he)
    obtain ⟨W, hn, hW, hs⟩ :=
      locallyConnectedSpace_iff_connected_subsets.mp inferInstance t _ hw
    have hm := principal_component (hW.image γ γ.continuous.continuousOn)
      (image_subset_iff.mpr hs) ⟨t, mem_of_mem_nhds hn, he⟩
    exact mem_of_superset hn (image_subset_iff.mp hm)
  have he := hc.eq_univ ⟨0, γ.source⟩
  exact γ.target.symm.trans (show (1 : I) ∈ γ ⁻¹' {limit} from he.symm ▸ mem_univ _)

private theorem closed_trace {f : Space → Space} (hf : Continuous f) :
    IsClosed {x : Cone | f (body x) = body x} := by
  by_cases hp : ∃ y, f (body y) = limit
  · obtain ⟨y, hy⟩ := hp
    suffices he : {x : Cone | f (body x) = body x} = ∅ from he.symm ▸ isClosed_empty
    apply eq_empty_of_forall_notMem
    intro x hx
    have h := (PathConnectedSpace.joined y x).map (hf.comp embedding_body.continuous)
    change Joined (f (body y)) (f (body x)) at h
    rw [hy, show f (body x) = body x from hx] at h
    exact Option.some_ne_none x (path_from_limit h)
  push Not at hp
  have hr (x : Cone) : ∃ z, f (body x) = body z := by
    cases he : f (body x) with
    | none => exact (hp x he).elim
    | some z => exact ⟨z, rfl⟩
  let r := read ∘ f ∘ body
  have hc : Continuous r := by
    apply continuous_iff_continuousAt.mpr
    intro x
    refine ContinuousAt.comp (g := read) ?_ (hf.comp embedding_body.continuous).continuousAt
    obtain ⟨z, hz⟩ := hr x
    change ContinuousAt read (f (body x))
    rw [hz]
    exact read_cont z
  have he : {x : Cone | f (body x) = body x} = {x | r x = id x} := by
    ext x
    obtain ⟨z, hz⟩ := hr x
    change f (body x) = body x ↔ read (f (body x)) = x
    rw [hz]
    exact embedding_body.injective.eq_iff
  rw [he]
  exact isClosed_eq hc continuous_id

/-- The trace of a retract on the cone is closed. If the retract omits the extra
point, uniqueness of sequential limits forces it to miss a tail of the sequence. -/
theorem closedRetracts : ClosedRetracts Space where
  out A f hf ha he := by
    have hA : A = {x | f x = x} := by
      ext x
      exact ⟨fun hx ↦ he hx, fun hx ↦ (show f x = x from hx) ▸ ha x⟩
    rw [hA]
    refine ⟨(closed_trace hf).isOpen_compl, ?_⟩
    intro hp
    change ∀ᶠ n in atTop, f (sequence n) ≠ sequence n
    by_contra hn
    obtain ⟨φ, hφ, hfix⟩ := exists_seq_forall_of_frequently
      (show ∃ᶠ n in atTop, f (sequence n) = sequence n from hn)
    have hlim := tendsto_sequence.comp hφ
    have ht := (hf.tendsto limit).comp hlim
    rw [show f ∘ sequence ∘ φ = sequence ∘ φ from funext hfix] at ht
    exact hp (UniqueSequentialLimitsSpace.eq_of_tendsto ht hlim)

/-- An irreducible set meets the open cone in at most one point. -/
theorem sober : SoberSpace Space where
  sober {S} hS _ := by
    have ht := (hS.isPreirreducible.preimage embedding_body).subsingleton
    have hf : S.Finite := by
      apply ((ht.finite.image body).insert limit).subset
      rintro (_ | x) hx
      · exact Or.inl rfl
      · exact Or.inr ⟨x, hx, rfl⟩
    obtain ⟨x, hx⟩ := hS.nonempty
    refine ⟨x, ?_⟩
    rw [IsGenericPoint, closure_singleton]
    exact ((hf.isDiscrete.subsingleton_of_isPreirreducible hS.2).eq_singleton_of_mem hx).symm

private theorem refine_body {U : Set Space} (hu : IsOpen U) (x : Cone) (hx : body x ∈ U) :
    ∃ V : Set Space, IsOpen V ∧ body x ∈ V ∧ interior (closure V) ⊆ U := by
  have hw : ∃ W, IsOpen W ∧ body x ∈ W ∧ ¬ ∀ᶠ n in atTop, sequence n ∈ W := by
    by_contra! h
    exact incompatible tendsto_sequence (x := x)
      (tendsto_nhds.mpr fun W ho hm ↦ h W ho hm)
  obtain ⟨W, ho, hm, ht⟩ := hw
  have : CompactSpace Cone := UniformCone.compactSpace
  obtain ⟨B, hb, hxb, hc⟩ := normal_exists_closure_subset (isClosed_singleton (x := x))
    ((hu.inter ho).preimage embedding_body.continuous) (singleton_subset_iff.mpr ⟨hx, hm⟩)
  rw [embedding_body.isEmbedding.closure_eq_preimage_closure_image] at hc
  refine ⟨_, embedding_body.isOpenMap B hb, ⟨x, hxb rfl, rfl⟩, ?_⟩
  rintro (_ | y) hy
  · refine (ht ?_).elim
    filter_upwards [tendsto_sequence.eventually (isOpen_interior.mem_nhds hy)] with n hn
    have hh : sequence n ∈ closure (body '' B) := interior_subset hn
    exact (hc (a := UniformCone.base (pure n)) hh).2
  · have hh : body y ∈ closure (body '' B) := interior_subset hy
    exact (hc (a := y) hh).1

private def cutoff (n : ℕ) : ℝ := 1 - 1 / ((n : ℝ) + 1)

private theorem arm_piece {U : Set Space} (hu : IsOpen U) (n : ℕ) :
    ∃ B : Set Cone, IsOpen B ∧ (sequence n ∈ U → UniformCone.base (pure n) ∈ B) ∧
      ∀ y ∈ closure B, body y ∈ U ∧ body y ∈ arms {pure n} ∧
        cutoff n < height (body y) ∧ sequence n ∈ U := by
  by_cases hn : sequence n ∈ U
  · have : CompactSpace Cone := UniformCone.compactSpace
    have ha := open_arm n
    have ht : IsOpen {p | cutoff n < height p} := isOpen_lt continuous_const continuous_height
    have hs : sequence n ∈ U ∩ (arms {pure n} ∩ {p | cutoff n < height p}) := by
      refine ⟨hn, ⟨(pure n, ⟨1, zero_lt_one, le_rfl⟩), ⟨rfl, trivial⟩, rfl⟩, ?_⟩
      change 1 - 1 / ((n : ℝ) + 1) < 1
      exact sub_lt_self _ (by positivity)
    obtain ⟨B, hb, hm, hc⟩ := normal_exists_closure_subset
      (isClosed_singleton (x := UniformCone.base (pure n : Ultrafilter ℕ)))
      ((hu.inter (ha.inter ht)).preimage embedding_body.continuous) (singleton_subset_iff.mpr hs)
    exact ⟨B, hb, fun _ ↦ hm rfl, fun _ hy ↦ ⟨(hc hy).1, (hc hy).2.1, (hc hy).2.2, hn⟩⟩
  exact ⟨∅, isOpen_empty, fun h ↦ (hn h).elim, by simp⟩

private theorem below_top (B : ℕ → Set Cone)
    (hb : ∀ n y, y ∈ closure (B n) → cutoff n < height (body y)) {x : Cone}
    (hx : x ∈ closure (⋃ n, B n)) (hl : height (body x) < 1) :
    ∃ n, x ∈ closure (B n) := by
  obtain ⟨m, hm⟩ := exists_nat_one_div_lt (sub_pos.mpr hl)
  have hc : IsClosed ((⋃ n ∈ Iic m, closure (B n)) ∪ {y | cutoff m ≤ height (body y)}) :=
    ((finite_Iic m).isClosed_biUnion fun _ _ ↦ isClosed_closure).union
      (isClosed_le continuous_const (continuous_height.comp embedding_body.continuous))
  have hs : (⋃ n, B n) ⊆ (⋃ n ∈ Iic m, closure (B n)) ∪ {y | cutoff m ≤ height (body y)} := by
    apply iUnion_subset
    intro n y hy
    rcases le_total n m with h | h
    · exact Or.inl (mem_iUnion₂.mpr ⟨n, h, subset_closure hy⟩)
    have hle : cutoff m ≤ cutoff n :=
      sub_le_sub_left (one_div_le_one_div_of_le (by positivity)
        (add_le_add_left (Nat.cast_le.mpr h) _)) _
    exact Or.inr (hle.trans (hb n y (subset_closure hy)).le)
  rcases closure_minimal hs hc hx with h | h
  · obtain ⟨n, _, hn⟩ := mem_iUnion₂.mp h
    exact ⟨n, hn⟩
  exact (not_le.mpr (show height (body x) < cutoff m from (lt_sub_comm.mp hm)) h).elim

private theorem refine_limit {U : Set Space} (hu : IsOpen U) (hp : limit ∈ U) :
    ∃ V : Set Space, IsOpen V ∧ limit ∈ V ∧ interior (closure V) ⊆ U := by
  choose B ho hm hc using arm_piece hu
  let V := insert limit (body '' (⋃ n, B n))
  have he : body ⁻¹' V = ⋃ n, B n := by
    rw [← embedding_body.injective.preimage_image (⋃ n, B n)]
    ext x
    exact or_iff_right (Option.some_ne_none x)
  have hv : IsOpen V := by
    refine ⟨by rw [he]; exact isOpen_iUnion ho, fun _ ↦ (hu.2 hp).mono fun n hn ↦ ?_⟩
    exact Or.inr ⟨_, mem_iUnion.mpr ⟨n, hm n hn⟩, rfl⟩
  have low (x : Cone) (hx : body x ∈ interior (closure V)) (hl : height (body x) < 1) :
      body x ∈ U ∧ ∃ n, body x ∈ arms {pure n} ∧ sequence n ∈ U := by
    have h : body x ∈ closure V := interior_subset hx
    change x ∈ body ⁻¹' closure V at h
    rw [embedding_body.isOpenMap.preimage_closure_eq_closure_preimage
      embedding_body.continuous, he] at h
    obtain ⟨n, hn⟩ := below_top B (fun n y hy ↦ (hc n y hy).2.2.1) h hl
    obtain ⟨hy, ha, _, ht⟩ := hc n x hn
    exact ⟨hy, n, ha, ht⟩
  refine ⟨V, hv, Or.inl rfl, ?_⟩
  rintro (_ | _ | ⟨a, t⟩) hx
  · exact hp
  · exact (low UniformCone.apex hx zero_lt_one).1
  rcases t.property.2.eq_or_lt with ht | ht
  · have hh : Continuous (fun s : ConeHeight ↦ chart (a, s)) :=
      chart_open.continuous.comp (continuous_const.prodMk continuous_id)
    have ht' : t ∈ closure (Iio t) := by rw [closure_Iio]; exact le_rfl
    obtain ⟨s, hs, hst⟩ := mem_closure_iff.mp ht' _
      (isOpen_interior.preimage hh) hx
    obtain ⟨n, ⟨⟨b, u⟩, hb, heq⟩, hn⟩ :=
      (low (UniformCone.of (a, s)) hs (lt_of_lt_of_le hst t.property.2)).2
    have ha : a = pure n :=
      (congrArg Prod.fst (chart_open.injective heq)).symm.trans hb.1
    have ht1 : t = (⟨1, zero_lt_one, le_rfl⟩ : ConeHeight) := Subtype.ext ht
    subst a t
    exact hn
  · exact (low (UniformCone.of (a, t)) hx ht).1

/-- The regular open subsets form a basis, even at the added limit. -/
theorem semiregular : SemiregularSpace Space := by
  refine semiregularSpace_iff_isRegularOpen.mpr
    (TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) ?_)
  intro x U hx hu
  obtain ⟨V, hv, hy, hs⟩ :
      ∃ V : Set Space, IsOpen V ∧ x ∈ V ∧ interior (closure V) ⊆ U := by
    cases x with
    | none => exact refine_limit hu hx
    | some x => exact refine_body hu x hx
  refine ⟨interior (closure V), ?_, interior_maximal subset_closure hv hy, hs⟩
  refine Subset.antisymm (interior_mono ?_) (interior_maximal subset_closure isOpen_interior)
  exact closure_minimal interior_subset isClosed_closure

end TopologyByExample.SequenceCone
