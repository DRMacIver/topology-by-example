/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Universe.OpenCells
public import TopologyByExample.Theorems.CantorCubeSequences
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.QSetExtent
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Topology.Maps.Proper.Basic

/-!
# Countable fibres over a Rothberger space

Suppose the covering number of the meagre ideal is smaller than the bounding number.
A closed relation from a Rothberger space into Cantor space with countable sections
can reach fewer than the covering number of points of any Q-set.

On a small Q-set, any sequence of natural-valued functions can be read eventually
correctly by continuous functions on the whole Cantor space. Rothberger selection
on the parameter space gives one sequence matching these readings infinitely often
at every point of every fibre. For small sets of strong measure zero we also show
closure under taking the union of the countable sections. When the splitting
number is large we apply the same bound to subsequential limits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Filter Set Topology PiNat

namespace TopologyByExample

open CardinalCharacteristics CoverGames

variable {I X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Read a single function on a Q-set by inspecting longer and longer prefixes. -/
private theorem read_on_qset (e : I ↪ (ℕ → Bool)) (hq : IsQSubset (range e)) (f : I → ℕ) :
    ∃ g : ℕ → (ℕ → Bool) → ℕ, (∀ l, Continuous (g l)) ∧
      ∀ i, ∀ᶠ l in atTop, g l (e i) = f i := by
  classical
  choose C hc he using fun k ↦ hq (e '' {i | f i = k}) (image_subset_range _ _)
  let F (j : ℕ) := C j.unpair.1 j.unpair.2
  have cover (i : I) : ∃ j, e i ∈ F j := by
    have hi : e i ∈ e '' {a | f a = f i} := ⟨i, rfl, rfl⟩
    rw [he] at hi
    obtain ⟨l, hl, -⟩ := mem_iUnion.mp hi
    exact ⟨Nat.pair (f i) l, by simpa only [F, Nat.unpair_pair] using hl⟩
  let hits (s : Set (ℕ → Bool)) := {j | (s ∩ F j).Nonempty}
  let read (s : Set (ℕ → Bool)) := (sInf (hits s)).unpair.1
  refine ⟨fun l y ↦ read (cylinder y l), fun l ↦ continuous_def.mpr fun s _ ↦ ?_, fun i ↦ ?_⟩
  · refine isOpen_iff_mem_nhds.mpr fun y hy ↦ mem_of_superset
      ((isOpen_cylinder _ y l).mem_nhds (self_mem_cylinder _ _)) fun z hz ↦ ?_
    change read (cylinder z l) ∈ s
    rwa [mem_cylinder_iff_eq.mp hz]
  obtain ⟨j, hj⟩ := cover i
  have detect (k : ℕ) : ∀ᶠ l in atTop, k ∈ hits (cylinder (e i) l) → e i ∈ F k := by
    by_cases hk : e i ∈ F k
    · exact Eventually.of_forall fun _ _ ↦ hk
    obtain ⟨n, hs⟩ := exists_disjoint_cylinder (hc k.unpair.1 k.unpair.2) hk
    filter_upwards [eventually_ge_atTop n] with l hl
    rintro ⟨y, hy, hy'⟩
    exact (disjoint_left.mp hs hy' (cylinder_anti _ hl hy)).elim
  filter_upwards [(eventually_all_finite (finite_Iic j)).mpr fun k _ ↦ detect k] with l hl
  have hm : j ∈ hits (cylinder (e i) l) := ⟨_, self_mem_cylinder _ _, hj⟩
  have hr := hl _ (Nat.sInf_le hm) (Nat.sInf_mem ⟨j, hm⟩)
  have hi : e i ∈ e '' {a | f a = read (cylinder (e i) l)} := by
    rw [he]
    exact mem_iUnion.mpr ⟨_, hr, mem_range_self _⟩
  obtain ⟨a, ha, hai⟩ := hi
  obtain rfl := e.injective hai
  exact ha.symm

/-- Below the bounding number one prefix length per coordinate suffices eventually
for each point of a Q-set. -/
theorem IsQSubset.exists_continuous_reading {e : I ↪ (ℕ → Bool)}
    (hq : IsQSubset (range e)) (hi : #I < boundingNumber) (f : I → ℕ → ℕ) :
    ∃ g : ℕ → (ℕ → Bool) → ℕ, (∀ n, Continuous (g n)) ∧
      ∀ i, ∀ᶠ n in atTop, g n (e i) = f i n := by
  choose v hv he using fun n ↦ read_on_qset e hq fun i ↦ f i n
  choose l hl using fun i n ↦ eventually_atTop.mp (he n i)
  obtain ⟨b, hb⟩ := isEventuallyBounded_of_cardinal_lt
    (mk_range_le.trans_lt hi : #(range l) < boundingNumber)
  exact ⟨fun n ↦ v n (b n), fun n ↦ hv n _, fun i ↦
    (hb _ (mem_range_self i)).mono fun n hn ↦ hl i n _ hn⟩

/-- Match every point of every countable section of a closed relation. Each inning
of the Rothberger selection allocates a separate sequence of coordinates to a fibre. -/
private theorem match_sections [CompactSpace Y] (hX : Wins .point .one .sequence X)
    (K : Set (X × Y)) (hc : IsClosed K) (hs : ∀ x : X, {y | (x, y) ∈ K}.Countable)
    (f : ℕ → Y → ℕ) (hf : ∀ n, Continuous (f n)) :
    ∃ g : ℕ → ℕ, ∀ x y, (x, y) ∈ K → ∃ n, g n = f n y := by
  classical
  cases isEmpty_or_nonempty X with
  | inl h => exact ⟨0, fun x ↦ isEmptyElim x⟩
  | inr h =>
    let U (i : ℕ) (v : ℕ → ℕ) := {x : X | ∀ y, (x, y) ∈ K →
      ∃ j, v j = f (Nat.pair i j) y}
    have hu (i : ℕ) (v : ℕ → ℕ) : IsOpen (U i v) := by
      let B := ⋂ j, (f (Nat.pair i j)) ⁻¹' ({v j}ᶜ : Set ℕ)
      have hb : IsClosed B :=
        isClosed_iInter fun j ↦ (isClosed_discrete _).preimage (hf _)
      have he : U i v = (Prod.fst '' (K ∩ Prod.snd ⁻¹' B))ᶜ := by
        ext x
        constructor
        · rintro hx ⟨⟨z, y⟩, ⟨hy, hy'⟩, rfl⟩
          obtain ⟨j, hj⟩ := hx y hy
          exact mem_iInter.mp (show y ∈ B from hy') j hj.symm
        · intro hx y hy
          by_contra! hn
          exact hx ⟨(x, y), ⟨hy, mem_iInter.mpr fun j ↦ Ne.symm (hn j)⟩, rfl⟩
      rw [he]
      exact (isClosedMap_fst_of_compactSpace _ (hc.inter (hb.preimage continuous_snd))).isOpen_compl
    have legal (i : ℕ) : Legal .point (range (U i)) := by
      refine ⟨range_nonempty _, forall_mem_range.mpr (hu i), fun hn ↦ (hn rfl).elim, ?_⟩
      rintro _ ⟨x, rfl⟩
      have : Countable {y | (x, y) ∈ K} := (hs x).to_subtype
      obtain ⟨a, ha⟩ := exists_injective_nat {y | (x, y) ∈ K}
      let v := Function.extend a (fun y ↦ f (Nat.pair i (a y)) y.val) (fun _ ↦ 0)
      refine ⟨_, mem_range_self (f := U i) v, singleton_subset_iff.mpr fun y hy ↦ ?_⟩
      exact ⟨a ⟨y, hy⟩, ha.extend_apply _ _ _⟩
    obtain ⟨F, -, hF⟩ := hX.out
    obtain ⟨hp, hcov⟩ := hF _ legal
    have step (i : ℕ) : ∃ v, F (fun n ↦ range (U n)) i = {U i v} := by
      obtain ⟨u, hu'⟩ := (hp i).2
      obtain ⟨v, rfl⟩ := (hp i).1 (hu'.symm ▸ mem_singleton u)
      exact ⟨v, hu'⟩
    choose v hv using step
    refine ⟨fun n ↦ v n.unpair.1 n.unpair.2, fun x y hy ↦ ?_⟩
    obtain ⟨u, hu', hxu⟩ := hcov {x} ⟨x, rfl⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp hu'
    rw [hv i, mem_singleton_iff] at hi
    subst u
    obtain ⟨j, hj⟩ := singleton_subset_iff.mp hxu y hy
    exact ⟨Nat.pair i j, by simpa only [Nat.unpair_pair] using hj⟩

/-- One sequence agrees infinitely often at every point reached by countable
sections of a closed relation over a Rothberger space. -/
theorem CoverGames.Wins.match_countable_sections [CompactSpace Y]
    (hX : Wins .point .one .sequence X) {K : Set (X × Y)} (hc : IsClosed K)
    (hs : ∀ x : X, {y | (x, y) ∈ K}.Countable) (f : ℕ → Y → ℕ) (hf : ∀ n, Continuous (f n)) :
    ∃ g : ℕ → ℕ, ∀ x y, (x, y) ∈ K → ∀ N, ∃ n ≥ N, g n = f n y := by
  choose a ha using fun i ↦ match_sections hX K hc hs (fun j ↦ f (Nat.pair i j))
    (fun _ ↦ hf _)
  refine ⟨fun n ↦ a n.unpair.1 n.unpair.2, fun x y hy N ↦ ?_⟩
  obtain ⟨j, hj⟩ := ha N x y hy
  exact ⟨Nat.pair N j, Nat.left_le_pair _ _, by simpa only [Nat.unpair_pair] using hj⟩

/-- Even pointwise limits of continuous maps on the union of the sections
can reach fewer than cov(ℳ) points of a Q-set when cov(ℳ) < 𝔟. Convergence
is required only at the points used to witness membership. -/
theorem IsQSubset.lt_covering_of_section_limits [CompactSpace Y]
    {Q : Set (ℕ → Bool)} (hq : IsQSubset Q)
    (h : meagreCoveringNumber < boundingNumber) (hX : Wins .point .one .sequence X)
    {K : Set (X × Y)} (hc : IsClosed K) (hs : ∀ x : X, {y | (x, y) ∈ K}.Countable)
    (u : ℕ → Y → ℕ → Bool) (hu : ∀ n, Continuous (u n)) :
    #{z ∈ Q | ∃ x y, (x, y) ∈ K ∧ Tendsto (fun n ↦ u n y) atTop (𝓝 z)} <
      meagreCoveringNumber := by
  by_contra! hle
  refine lt_irrefl meagreCoveringNumber (hasCommonMatch_iff.mp ?_)
  intro I hi f
  obtain ⟨a⟩ := hi.trans hle
  let e : I ↪ (ℕ → Bool) := a.trans (Function.Embedding.subtype _)
  have he : IsQSubset (range e) := hq.mono (by
    rintro _ ⟨i, rfl⟩
    exact (a i).property.1)
  obtain ⟨v, hv, heq⟩ := he.exists_continuous_reading (hi.trans_lt h) f
  choose x y hy ht using fun i ↦ (a i).property.2
  have stable (i : I) (n : ℕ) : ∀ᶠ k in atTop, v n (u k (y i)) = v n (e i) :=
    (ht i).eventually (((hv n).continuousAt).eventually
      ((isOpen_discrete {v n (e i)}).mem_nhds rfl))
  choose l hl using fun i n ↦ eventually_atTop.mp (stable i n)
  obtain ⟨d, -, -, hd⟩ := OpenCells.exists_monotone_bound (hi.trans_lt h) l
  obtain ⟨g, hg⟩ := hX.match_countable_sections hc hs (fun n ↦ v n ∘ u (d n))
    (fun n ↦ (hv n).comp (hu _))
  refine ⟨g, fun i ↦ ?_⟩
  obtain ⟨N, hN⟩ := eventually_atTop.mp ((hd i).and (heq i))
  obtain ⟨n, hn, hgn⟩ := hg (x i) (y i) (hy i) N
  exact ⟨n, hgn.trans ((hl i n _ (hN n hn).1.le).trans (hN n hn).2)⟩

/-- In particular, when cov(ℳ) = ℵ₁ < 𝔟, only countably many points of a Q-set
can be reached in this way. -/
theorem IsQSubset.countable_of_countable_sections {Q : Set (ℕ → Bool)} (hq : IsQSubset Q)
    (hm : meagreCoveringNumber = aleph 1) (hb : aleph 1 < boundingNumber)
    (hX : Wins .point .one .sequence X) {K : Set (X × (ℕ → Bool))} (hc : IsClosed K)
    (hs : ∀ x : X, {y | (x, y) ∈ K}.Countable) :
    {y ∈ Q | ∃ x, (x, y) ∈ K}.Countable := by
  have ht := hq.lt_covering_of_section_limits (hm.trans_lt hb) hX hc hs
    (fun _ ↦ id) (fun _ ↦ continuous_id)
  rw [hm, lt_aleph_one_iff] at ht
  refine (le_aleph0_iff_set_countable.mp ht).mono ?_
  rintro y ⟨hy, x, hx⟩
  exact ⟨hy, x, y, hx, tendsto_const_nhds⟩

namespace OpenCells

/-- The two conventions for taking the trace of a union of closed sets agree. -/
theorem isQSet_iff_isQSubset (Q : Set (ℕ → Bool)) : IsQSet Q ↔ IsQSubset Q := by
  unfold IsQSet IsQSubset
  simp_rw [inter_comm Q, iUnion_inter]

/-- Below the bounding number strong measure zero gives Rothberger selection.
Bound the prefix lengths needed to refine the covers pointwise. -/
theorem IsStrongMeasureZero.rothberger {S : Set (ℕ → Bool)} (hS : IsStrongMeasureZero S)
    (hs : #S < boundingNumber) : Wins .point .one .sequence S := by
  classical
  have select (U : ℕ → Set (Set S)) (hu : ∀ n, Legal .point (U n)) :
      ∃ v : ℕ → Set S, (∀ n, v n ∈ U n) ∧ ∀ x, ∃ n, x ∈ v n := by
    have refineAt (x : S) (n : ℕ) : ∃ k, ∃ u ∈ U n, Subtype.val ⁻¹' cylinder x.val k ⊆ u := by
      obtain ⟨u, hu', hx⟩ := (hu n).2.2.2 {x} ⟨x, rfl⟩
      obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp ((hu n).2.1 u hu')
      obtain ⟨k, hk⟩ := exists_disjoint_cylinder hv.isClosed_compl
        (notMem_compl_iff.mpr (show x.val ∈ V from hx (mem_singleton x)))
      exact ⟨k, _, hu', preimage_mono (disjoint_compl_left_iff_subset.mp hk)⟩
    choose l hl using refineAt
    obtain ⟨d, -, -, hd⟩ := exists_monotone_bound hs l
    obtain ⟨s, hhit⟩ := hS.exists_guess d
    let A (n : ℕ) : Set S := Subtype.val ⁻¹' cylinder (s n) (d n)
    have pick (n : ℕ) : ∃ u ∈ U n, (∃ w ∈ U n, A n ⊆ w) → A n ⊆ u := by
      by_cases h : ∃ w ∈ U n, A n ⊆ w
      · obtain ⟨w, hw, hsub⟩ := h
        exact ⟨w, hw, fun _ ↦ hsub⟩
      obtain ⟨w, hw⟩ := (hu n).1
      exact ⟨w, hw, fun h' ↦ (h h').elim⟩
    choose v hv hsub using pick
    refine ⟨v, hv, fun x ↦ ?_⟩
    obtain ⟨n, hn, hlt⟩ := ((hhit _ x.property).and_eventually (hd x)).exists
    obtain ⟨u, hu', hu''⟩ := hl x n
    refine ⟨n, hsub n ⟨u, hu', ?_⟩ hn⟩
    unfold A
    rw [← mem_cylinder_iff_eq.mp hn]
    exact (preimage_mono (cylinder_anti _ hlt.le)).trans hu''
  choose! v hv hcov using select
  refine ⟨fun U n ↦ {v U n}, ?_, ?_⟩
  · intro U V n he
    rw [show U = V from funext fun i ↦ he i trivial]
  · intro U hu
    refine ⟨fun n ↦ ⟨singleton_subset_iff.mpr (hv U hu n), _, rfl⟩, ?_⟩
    rintro _ ⟨x, rfl⟩
    obtain ⟨n, hn⟩ := hcov U hu x
    exact ⟨_, mem_iUnion.mpr ⟨n, rfl⟩, singleton_subset_iff.mpr hn⟩

private theorem IsStrongMeasureZero.rothberger_subset {S T : Set (ℕ → Bool)}
    (hS : IsStrongMeasureZero S) (hs : #S < boundingNumber) (ht : T ⊆ S) :
    Wins .point .one .sequence T :=
  IsStrongMeasureZero.rothberger (fun g ↦ (hS g).imp fun _ h ↦ ht.trans h)
    ((mk_le_mk_of_subset ht).trans_lt hs)

/-- The union of the countable sections of a closed relation over a strong measure
zero set of size below 𝔟 has strong measure zero. Other sections may be arbitrary. -/
theorem IsStrongMeasureZero.countable_sections {S : Set (ℕ → Bool)}
    (hS : IsStrongMeasureZero S) (hs : #S < boundingNumber)
    {K : Set ((ℕ → Bool) × (ℕ → Bool))} (hc : IsClosed K) :
    IsStrongMeasureZero {y | ∃ x ∈ S, {z | (x, z) ∈ K}.Countable ∧ (x, y) ∈ K} := by
  classical
  let T := {x ∈ S | {z | (x, z) ∈ K}.Countable}
  have hr := hS.rothberger_subset hs (show T ⊆ S from sep_subset _ _)
  have hK := hc.preimage (show Continuous (fun p : T × (ℕ → Bool) ↦ (p.1.val, p.2))
    from (continuous_subtypeVal.comp continuous_fst).prodMk continuous_snd)
  intro l
  let f (n : ℕ) (y : ℕ → Bool) := Encodable.encode (List.ofFn fun j : Fin (l n) ↦ y j)
  have hf (n : ℕ) : Continuous (f n) := by
    refine continuous_def.mpr fun s _ ↦ isOpen_iff_mem_nhds.mpr fun y hy ↦ mem_of_superset
      ((isOpen_cylinder _ y (l n)).mem_nhds (self_mem_cylinder _ _)) fun z hz ↦ ?_
    have he : f n z = f n y := congrArg (fun v : Fin (l n) → Bool ↦ Encodable.encode
      (List.ofFn v)) (funext fun j ↦ mem_cylinder_iff.mp hz j j.isLt)
    exact mem_preimage.mpr (he.symm ▸ show f n y ∈ s from hy)
  obtain ⟨g, hg⟩ := match_sections hr _ hK (fun x ↦ x.property.2) f hf
  refine ⟨fun n ↦ Function.invFun (f n) (g n), ?_⟩
  rintro y ⟨x, hx, hx', hxy⟩
  obtain ⟨n, hn⟩ := hg ⟨x, hx, hx'⟩ y hxy
  have he := (Function.invFun_eq (show g n ∈ range (f n) from ⟨y, hn.symm⟩)).trans hn
  have he' := List.ofFn_injective (Encodable.encode_injective he)
  exact mem_iUnion.mpr ⟨n, mem_cylinder_iff.mpr fun i hi ↦ (congrFun he' ⟨i, hi⟩).symm⟩

/-- When cov(ℳ) = ℵ₁ < 𝔟 a closed relation can reach only countably many
points of a Q-set through its countable fibres over a small strong measure
zero set. No condition is placed on the other fibres. -/
theorem IsStrongMeasureZero.countable_qset_trace {S Q : Set (ℕ → Bool)}
    (hS : IsStrongMeasureZero S) (hs : #S < boundingNumber) (hq : IsQSet Q)
    (hm : meagreCoveringNumber = aleph 1) (hb : aleph 1 < boundingNumber)
    {K : Set ((ℕ → Bool) × (ℕ → Bool))} (hc : IsClosed K) :
    {y ∈ Q | ∃ x ∈ S, {z | (x, z) ∈ K}.Countable ∧ (x, y) ∈ K}.Countable := by
  let T := {x ∈ S | {z | (x, z) ∈ K}.Countable}
  have hr := hS.rothberger_subset hs (show T ⊆ S from sep_subset _ _)
  have hK := hc.preimage (show Continuous (fun p : T × (ℕ → Bool) ↦ (p.1.val, p.2))
    from (continuous_subtypeVal.comp continuous_fst).prodMk continuous_snd)
  refine (((isQSet_iff_isQSubset Q).mp hq).countable_of_countable_sections hm hb hr hK
    (fun x ↦ x.property.2)).mono ?_
  rintro y ⟨hy, x, hx, hx', hxy⟩
  exact ⟨hy, ⟨x, hx, hx'⟩, hxy⟩

/-- If the splitting number is also large, any sequence of continuous maps on
Cantor space has a subsequence converging on the whole small strong measure zero
set, with only countably many limit values in any given Q-set. -/
theorem IsStrongMeasureZero.subsequence_avoids_qset {S Q : Set (ℕ → Bool)}
    (hS : IsStrongMeasureZero S) (hs : #S < boundingNumber) (hq : IsQSet Q)
    (hm : meagreCoveringNumber = aleph 1) (hb : aleph 1 < boundingNumber)
    (hsplit : #S < splittingNumber) (u : ℕ → (ℕ → Bool) → ℕ → Bool)
    (hu : ∀ n, Continuous (u n)) :
    ∃ (φ : ℕ → ℕ) (v : S → ℕ → Bool), StrictMono φ ∧
      (∀ x : S, Tendsto (fun n ↦ u (φ n) x.val) atTop (𝓝 (v x))) ∧
      (Q ∩ range v).Countable := by
  have hcard : #(S × ℕ) < splittingNumber := by
    rw [mk_prod, lift_id, lift_id, mk_nat]
    exact mul_lt_of_lt aleph0_lt_splittingNumber.le hsplit aleph0_lt_splittingNumber
  let w (n : ℕ) (p : S × ℕ) := u n p.1.val p.2
  obtain ⟨b, -, φ, hφ, ht⟩ :=
    ((seqCompactSpace_cantorCube_iff _).mpr hcard).isSeqCompact_univ
      (x := w) fun _ ↦ mem_univ _
  let v (x : S) (j : ℕ) := b (x, j)
  have hv (x : S) : Tendsto (fun n ↦ u (φ n) x.val) atTop (𝓝 (v x)) :=
    tendsto_pi_nhds.mpr fun j ↦ tendsto_pi_nhds.mp ht (x, j)
  refine ⟨φ, v, hφ, hv, ?_⟩
  let K := {p : S × (ℕ → Bool) | p.2 = p.1.val}
  have hc : IsClosed K := isClosed_eq continuous_snd (continuous_subtypeVal.comp continuous_fst)
  have hk (x : S) : {y | (x, y) ∈ K}.Countable := countable_singleton x.val
  have h := ((isQSet_iff_isQSubset Q).mp hq).lt_covering_of_section_limits (hm.trans_lt hb)
    (hS.rothberger hs) hc hk (fun n ↦ u (φ n)) (fun _ ↦ hu _)
  rw [hm, lt_aleph_one_iff] at h
  refine (le_aleph0_iff_set_countable.mp h).mono ?_
  rintro _ ⟨hy, x, rfl⟩
  exact ⟨hy, x, x.val, rfl, hv x⟩

end OpenCells

end TopologyByExample
