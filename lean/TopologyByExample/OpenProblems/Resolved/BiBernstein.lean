/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
import TopologyByExample.OpenProblems.Resolved.UniformClosures
import Mathlib.Order.Filter.Cocardinal
import Mathlib.SetTheory.Cardinal.Pigeonhole
import Mathlib.Topology.Order.LiminfLimsup

/-!
# A `C*`-embedded bi-Bernstein set of uniform ultrafilters on `ω₁`

Assume `2 ^ ℵ₁ = 𝔠`. The space `U(ω₁)` of uniform ultrafilters on `ω₁` has `2 ^ 𝔠` points, hence
`2 ^ 𝔠` countable subsets, and the closure of an infinite countable discrete subset is a copy of
`βℕ`, so it has `2 ^ 𝔠` points. Choosing two points in each of these closures, all of them
distinct, gives a set `B` such that neither `B` nor its complement contains an infinite compact
set.

Such a set is `C*`-embedded, without any additional axiom. It is dense, so a bounded continuous
function on `B` that cannot be extended gives two open sets whose closures meet, but only outside
`B`. The intersection of the closures is infinite by the result on TBE-OP-2596, a contradiction.

This is one direction of TBE-OP-3732, a question in the list *Problems on `βℕ`* of K. P. Hart and
J. van Mill.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


public section

open Set Filter Topology Cardinal Function

namespace TopologyByExample.OpenProblems.Resolved.BiBernstein

open BetaNatAndUltrafilters OrdinalCombinatorics

private abbrev W := OrdinalCombinatorics.OmegaOne

private abbrev U := {u : Ultrafilter W // ∀ A : Set W, A ∈ u → #A = (ℵ₁ : Cardinal.{0})}

private theorem mk_omegaOne : #W = (ℵ₁ : Cardinal.{0}) := by
  simp [W, OrdinalCombinatorics.OmegaOne]

private theorem isClosed_uniform :
    IsClosed {u : Ultrafilter W | ∀ A : Set W, A ∈ u → #A = (ℵ₁ : Cardinal.{0})} := by
  have : {u : Ultrafilter W | ∀ A : Set W, A ∈ u → #A = (ℵ₁ : Cardinal.{0})} =
      ⋂ (A : Set W) (_ : #A ≠ (ℵ₁ : Cardinal.{0})), {u | A ∈ u}ᶜ := by
    ext u
    simp only [mem_ofPred_eq, mem_iInter, mem_compl_iff, ne_eq]
    exact ⟨fun h A h₁ h₂ => h₁ (h A h₂), fun h A h₁ => by_contra fun h₂ => h A h₂ h₁⟩
  rw [this]
  exact isClosed_iInter fun A => isClosed_iInter fun _ =>
    (ultrafilter_isOpen_basic A).isClosed_compl

private instance : CompactSpace U := isCompact_iff_compactSpace.mp isClosed_uniform.isCompact

private theorem basicU {G : Set U} (hG : IsOpen G) {u : U} (hu : u ∈ G) :
    ∃ A ∈ u.val, ∀ v : U, A ∈ v.val → v ∈ G := by
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.mp hG
  obtain ⟨_, ⟨A, rfl⟩, h, hs⟩ := ultrafilterBasis_is_basis.exists_subset_of_mem_open hu hV
  exact ⟨A, h, fun v hv => hs hv⟩

private theorem not_countable_mem (u : U) {A : Set W} (hA : A ∈ u.val) : ¬ A.Countable := by
  intro h
  have := le_aleph0_iff_set_countable.mpr h
  rw [u.property A hA] at this
  exact this.not_gt aleph0_lt_aleph_one

/-- An uncountable set belongs to a uniform ultrafilter. -/
private theorem exists_uniform {S : Set W} (hS : ¬ S.Countable) : ∃ u : U, S ∈ u.val := by
  have hn : (cocountable ⊓ 𝓟 S : Filter W).NeBot := by
    rw [inf_principal_neBot_iff]
    intro V hV
    rw [mem_cocountable] at hV
    by_contra h
    exact hS (hV.mono (show S ⊆ Vᶜ from fun x hx hxV => h ⟨x, hxV, hx⟩))
  obtain ⟨u, hu⟩ := Ultrafilter.exists_le (cocountable ⊓ 𝓟 S)
  refine ⟨⟨u, fun A hA => le_antisymm ((mk_set_le A).trans_eq mk_omegaOne) ?_⟩,
    hu.trans inf_le_right (mem_principal_self S)⟩
  by_contra h
  have hc : A.Countable := by
    rw [← le_aleph0_iff_set_countable]
    exact Order.lt_succ_iff.mp ((not_le.mp h).trans_eq succ_aleph0.symm)
  have : Aᶜ ∈ u := hu.trans inf_le_left (mem_cocountable.mpr (by rwa [compl_compl]))
  exact Ultrafilter.compl_mem_iff_notMem.mp this hA

/-- Countably many disjoint uncountable subsets of an uncountable set. -/
private theorem exists_split {S : Set W} (hS : ¬ S.Countable) :
    ∃ P : ℕ → Set W, (∀ n, P n ⊆ S) ∧ (∀ n, ¬ (P n).Countable) ∧ Pairwise (Disjoint on P) := by
  have h1 : #S = (ℵ₁ : Cardinal.{0}) := by
    refine le_antisymm ((mk_set_le S).trans_eq mk_omegaOne) ?_
    rw [← succ_aleph0, Order.succ_le_iff, ← not_le, le_aleph0_iff_set_countable]
    exact hS
  obtain ⟨e⟩ : Nonempty (ℕ × S ≃ S) := by
    rw [← Cardinal.eq, mk_prod, lift_id, lift_id, mk_nat, h1]
    exact mul_eq_right aleph0_lt_aleph_one.le aleph0_lt_aleph_one.le aleph0_ne_zero
  refine ⟨fun n => range fun x : S => (e (n, x)).val, fun n => ?_, fun n hc => ?_, ?_⟩
  · rintro _ ⟨x, rfl⟩
    exact (e (n, x)).property
  · have hi : Function.Injective fun x : S => (e (n, x)).val := fun x y h => by
      simpa using e.injective (Subtype.val_injective h)
    refine hS ?_
    have h2 := hc.preimage hi
    rw [preimage_range] at h2
    exact countable_coe_iff.1 (countable_univ_iff.1 h2)
  · refine fun m n hmn => disjoint_left.2 ?_
    rintro _ ⟨x, rfl⟩ ⟨y, h⟩
    have h2 := e.injective (Subtype.val_injective h)
    exact hmn (congrArg Prod.fst h2).symm

/-- A nonempty open set of uniform ultrafilters is infinite. -/
private theorem infinite_of_isOpen {G : Set U} (hG : IsOpen G) (hne : G.Nonempty) :
    G.Infinite := by
  obtain ⟨u, hu⟩ := hne
  obtain ⟨A, hA, h⟩ := basicU hG hu
  obtain ⟨P, hPA, hP, hd⟩ := exists_split (not_countable_mem u hA)
  choose v hv using fun n => exists_uniform (hP n)
  refine infinite_of_injective_forall_mem (f := v) (fun m n hmn => ?_)
    fun n => h _ (mem_of_superset (hv n) (hPA n))
  by_contra hne
  obtain ⟨x, hx, hx'⟩ := Filter.nonempty_of_mem (inter_mem (hv m) (hmn ▸ hv n))
  exact disjoint_left.1 (hd hne) hx hx'

/-! ### Extension of functions -/

/-- A subset meeting every infinite compact set whose complement contains none is
`C*`-embedded. -/
private theorem isCStarEmbedded {B : Set U}
    (hB : ∀ K : Set U, IsCompact K → K.Infinite → (K ∩ B).Nonempty) : IsCStarEmbedded B := by
  rintro f ⟨M, hM⟩
  have hdense : Dense B := by
    rw [dense_iff_inter_open]
    intro G hG hne
    obtain ⟨u, hu⟩ := hne
    obtain ⟨A, hA, h⟩ := basicU hG hu
    have hclop : IsClopen {v : U | A ∈ v.val} :=
      ⟨(ultrafilter_isClosed_basic A).preimage continuous_subtypeVal,
        (ultrafilter_isOpen_basic A).preimage continuous_subtypeVal⟩
    exact (hB _ hclop.isClosed.isCompact (infinite_of_isOpen hclop.isOpen ⟨u, hA⟩)).mono
      (inter_subset_inter_left _ fun v hv => h v hv)
  have hdi : IsDenseInducing (Subtype.val : B → U) :=
    ⟨IsInducing.subtypeVal, by rwa [DenseRange, Subtype.range_val]⟩
  -- the two level sets have disjoint closures
  have hsep {r s : ℝ} (hrs : r < s) {x : U} (h1 : x ∈ closure (Subtype.val '' {b : B | f b < r}))
      (h2 : x ∈ closure (Subtype.val '' {b : B | s < f b})) : False := by
    obtain ⟨G₁, hG₁, hr⟩ := isOpen_induced_iff.1 (isOpen_Iio (a := r) |>.preimage f.continuous)
    obtain ⟨G₂, hG₂, hs⟩ := isOpen_induced_iff.1 (isOpen_Ioi (a := s) |>.preimage f.continuous)
    have hle {G : Set U} (hG : IsOpen G) {T : Set ℝ} (hT : IsClosed T)
        (h : ∀ b : B, b.val ∈ G → f b ∈ T) (b : B) (hb : b.val ∈ closure G) : f b ∈ T := by
      replace hb := closure_minimal (hdense.open_subset_closure_inter hG) isClosed_closure hb
      have h3 : b ∈ closure (Subtype.val ⁻¹' G : Set B) := by
        rw [closure_subtype, Subtype.image_preimage_coe]
        rwa [inter_comm] at hb
      exact closure_minimal (fun c hc => h c hc) (hT.preimage f.continuous) h3
    have hfin : (closure G₁ ∩ closure G₂).Finite := by
      by_contra hinf
      obtain ⟨b, hb, hbB⟩ := hB _ (isClosed_closure.inter isClosed_closure).isCompact hinf
      have h3 : f ⟨b, hbB⟩ ≤ r := hle hG₁ isClosed_Iic
        (fun c hc => le_of_lt (hr.subset hc)) ⟨b, hbB⟩ hb.1
      have h4 : s ≤ f ⟨b, hbB⟩ := hle hG₂ isClosed_Ici
        (fun c hc => le_of_lt (hs.subset hc)) ⟨b, hbB⟩ hb.2
      linarith
    have hempty := UniformClosures.closure_inter_closure_eq_empty hG₁ hG₂ hfin
    refine notMem_empty x (hempty ▸ ⟨closure_mono ?_ h1, closure_mono ?_ h2⟩)
    · exact image_subset_iff.2 hr.superset
    · exact image_subset_iff.2 hs.superset
  have hlim (x : U) : ∃ c, Tendsto f (comap Subtype.val (𝓝 x)) (𝓝 c) := by
    have : (comap (Subtype.val : B → U) (𝓝 x)).NeBot := hdi.comap_nhds_neBot x
    have hK : ∀ᶠ y in map f (comap Subtype.val (𝓝 x)), y ∈ Icc (-M) M :=
      eventually_map.2 (Eventually.of_forall fun b => abs_le.1 (hM b))
    obtain ⟨c, -, hc⟩ := isCompact_Icc.exists_clusterPt (le_principal_iff.2 hK)
    refine ⟨c, isCompact_Icc.le_nhds_of_unique_clusterPt hK fun d _ hd => ?_⟩
    have hcl {T : Set ℝ} (hT : IsOpen T) {e : ℝ} (he : e ∈ T)
        (h : ClusterPt e (map f (comap Subtype.val (𝓝 x)))) :
        x ∈ closure (Subtype.val '' {b : B | f b ∈ T}) := by
      rw [mem_closure_iff_nhds]
      intro V hV
      have h3 := (mapClusterPt_iff_frequently.1 h) T (hT.mem_nhds he)
      obtain ⟨b, hb, hbV⟩ := (h3.and_eventually (preimage_mem_comap hV)).exists
      exact ⟨b.val, hbV, b, hb, rfl⟩
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hlt
    · obtain ⟨r, h3, h4⟩ := exists_between hlt
      obtain ⟨s, h5, h6⟩ := exists_between h4
      exact hsep h5 (hcl isOpen_Iio h3 hd) (hcl isOpen_Ioi h6 hc)
    · obtain ⟨r, h3, h4⟩ := exists_between hlt
      obtain ⟨s, h5, h6⟩ := exists_between h4
      exact hsep h5 (hcl isOpen_Iio h3 hc) (hcl isOpen_Ioi h6 hd)
  exact ⟨⟨hdi.extend f, hdi.continuous_extend hlim⟩, fun b =>
    hdi.extend_eq_of_tendsto (hdi.nhds_eq_comap b ▸ f.continuous.tendsto b)⟩

/-! ### The size of closures -/

/-- The limit of a sequence of uniform ultrafilters along an ultrafilter. -/
private noncomputable def lim (d : ℕ → U) (p : Ultrafilter ℕ) : U :=
  ⟨p.bind fun n => (d n).val, fun A hA => by
    obtain ⟨n, hn⟩ := Filter.nonempty_of_mem (show {n | A ∈ (d n).val} ∈ p from hA)
    exact (d n).property A hn⟩

private theorem mem_lim {d : ℕ → U} {p : Ultrafilter ℕ} {A : Set W} :
    A ∈ (lim d p).val ↔ {n | A ∈ (d n).val} ∈ p := Iff.rfl

private theorem lim_mem_closure (d : ℕ → U) (p : Ultrafilter ℕ) :
    lim d p ∈ closure (range d) := by
  rw [mem_closure_iff]
  intro G hG h
  obtain ⟨A, hA, hAG⟩ := basicU hG h
  obtain ⟨n, hn⟩ := Filter.nonempty_of_mem (mem_lim.1 hA)
  exact ⟨d n, hAG _ hn, n, rfl⟩

/-- An infinite set contains a sequence with at least `2 ^ 𝔠` limits. -/
private theorem exists_seq {K : Set U} (hK : K.Infinite) :
    ∃ d : ℕ → U, (∀ n, d n ∈ K) ∧ 2 ^ 𝔠 ≤ #(closure (range d)) := by
  have := hK.to_subtype
  obtain ⟨G, hG, hGo, hGd⟩ := exists_seq_infinite_isOpen_pairwise_disjoint K
  choose x hx using fun n => (hG n).nonempty
  have h1 (n : ℕ) : ∃ A ∈ (x n).val.val, ∀ v : K, A ∈ v.val.val → v ∈ G n := by
    obtain ⟨V, hV, h⟩ := isOpen_induced_iff.1 (hGo n)
    obtain ⟨A, hA, h'⟩ := basicU hV (show (x n).val ∈ V from (h ▸ hx n : x n ∈ _ ⁻¹' V))
    exact ⟨A, hA, fun v hv => h ▸ h' v.val hv⟩
  choose A hA hAG using h1
  refine ⟨fun n => (x n).val, fun n => (x n).property, ?_⟩
  -- a set belongs to at most one of the points
  let A' (n : ℕ) : Set W := A n \ ⋃ m ∈ Iio n, A m
  have hA' (n : ℕ) : A' n ∈ (x n).val.val := by
    refine inter_mem (hA n) (Ultrafilter.compl_mem_iff_notMem.2 fun h => ?_)
    obtain ⟨m, hm, h⟩ := (Ultrafilter.finite_biUnion_mem_iff (finite_Iio n)).1 h
    exact disjoint_left.1 (hGd (ne_of_lt hm)) (hAG m _ h) (hx n)
  have hd {m n : ℕ} (hmn : m ≠ n) : Disjoint (A' m) (A' n) := by
    rcases lt_or_gt_of_ne hmn with h | h
    · exact disjoint_left.2 fun y hy hy' => hy'.2 (mem_iUnion₂.2 ⟨m, h, hy.1⟩)
    · exact disjoint_left.2 fun y hy hy' => hy.2 (mem_iUnion₂.2 ⟨n, h, hy'.1⟩)
  have hkey (p : Ultrafilter ℕ) (S : Set ℕ) :
      (⋃ n ∈ S, A' n) ∈ (lim (fun n => (x n).val) p).val ↔ S ∈ p := by
    rw [mem_lim]
    have : {n | (⋃ n ∈ S, A' n) ∈ (x n).val.val} = S := by
      ext n
      refine ⟨fun h => ?_, fun h => mem_of_superset (hA' n) (subset_biUnion_of_mem (u := A') h)⟩
      obtain ⟨y, hy, hy'⟩ := Filter.nonempty_of_mem (inter_mem h (hA' n))
      obtain ⟨m, hm, hym⟩ := mem_iUnion₂.1 hy
      by_contra hn
      exact disjoint_left.1 (hd (fun h : m = n => hn (h ▸ hm))) hym hy'
    rw [this]
  have hinj : Function.Injective fun p : Ultrafilter ℕ =>
      (⟨lim (fun n => (x n).val) p, lim_mem_closure _ p⟩ :
        closure (range fun n => (x n).val)) := by
    intro p q hpq
    have h2 : lim (fun n => (x n).val) p = lim (fun n => (x n).val) q := congrArg Subtype.val hpq
    ext S
    rw [← hkey p S, ← hkey q S, h2]
  have h3 := mk_le_of_injective hinj
  rwa [mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0] at h3

/-! ### The construction -/

/-- Injective choice from sets that are at least as large as the index set. -/
private theorem exists_choice {ι α : Type} (A : ι → Set α) (h : ∀ i, #ι ≤ #(A i)) :
    ∃ c : ι → α, Function.Injective c ∧ ∀ i, c i ∈ A i := by
  classical
  obtain ⟨_, _, hord⟩ := exists_ord_eq_type_lt ι
  have hex (i : ι) (p : ∀ j, j < i → α) : ∃ x ∈ A i, ∀ j (hj : j < i), p j hj ≠ x := by
    by_contra! H
    have h1 : A i ⊆ range fun j : Iio i ↦ p j.val j.property := fun x hx ↦ by
      obtain ⟨j, hj, h⟩ := H x hx
      exact ⟨⟨j, hj⟩, h⟩
    exact absurd ((mk_le_mk_of_subset h1).trans mk_range_le)
      (not_le.mpr ((mk_Iio_lt i hord).trans_le (h i)))
  choose g hg hne using hex
  let c : ι → α := WellFoundedLT.fix g
  have hc (i : ι) : c i = g i fun j _ ↦ c j := WellFoundedLT.fix_eq g i
  have hlt {i j : ι} (hij : i < j) : c i ≠ c j := by
    have h := hne j (fun k _ ↦ c k) i hij
    rwa [← hc j] at h
  refine ⟨c, fun i j hij ↦ ?_, fun i ↦ by rw [hc i]; exact hg _ _⟩
  by_contra h
  rcases lt_or_gt_of_ne h with h | h
  exacts [hlt h hij, hlt h hij.symm]

private theorem mk_uniform_le (h : (2 : Cardinal.{0}) ^ (ℵ₁ : Cardinal.{0}) = 𝔠) :
    #U ≤ 2 ^ 𝔠 := by
  have : Infinite W := infinite_iff.2 (mk_omegaOne ▸ aleph0_lt_aleph_one.le)
  refine (mk_subtype_le _).trans ?_
  rw [mk_ultrafilter_of_infinite, mk_omegaOne, h]

/-- The positive half of TBE-OP-3732: if `2 ^ ℵ₁ = 𝔠`, then there is a `C*`-embedded bi-Bernstein
set of uniform ultrafilters on `ω₁`. -/
theorem op3732_of_two_power_aleph_one_eq
    (h : (2 : Cardinal.{0}) ^ (ℵ₁ : Cardinal.{0}) = 𝔠) : CstarEmbeddedBiBernsteinInUOmega1 := by
  let ι := {d : ℕ → U // 2 ^ 𝔠 ≤ #(closure (range d))} × Bool
  have hι : #ι ≤ 2 ^ 𝔠 := by
    have h1 : #(ℕ → U) ≤ 2 ^ 𝔠 := by
      rw [← power_def, mk_nat]
      refine (power_le_power_right (mk_uniform_le h)).trans ?_
      rw [← power_mul, continuum_mul_aleph0]
    have h0 : ℵ₀ ≤ (2 : Cardinal.{0}) ^ 𝔠 := aleph0_le_continuum.trans (cantor _).le
    rw [mk_prod, lift_id, lift_id, mk_bool]
    exact mul_le_of_le h0 ((mk_subtype_le _).trans h1) ((natCast_le_aleph0 (n := 2)).trans h0)
  obtain ⟨c, hc, hcm⟩ := exists_choice (fun i : ι => closure (range i.1.val))
    fun i => hι.trans i.1.property
  let B : Set U := range fun d => c (d, true)
  have key (K : Set U) (hK : IsCompact K) (hKi : K.Infinite) (b : Bool) :
      ∃ d, c (d, b) ∈ K := by
    obtain ⟨d, hdK, hd⟩ := exists_seq hKi
    exact ⟨⟨d, hd⟩, closure_minimal (range_subset_iff.2 hdK) hK.isClosed (hcm (⟨d, hd⟩, b))⟩
  refine ⟨B, isCStarEmbedded fun K hK hKi => ?_, fun K hK hKi => ⟨fun hs => ?_, fun hs => ?_⟩⟩
  · obtain ⟨d, hd⟩ := key K hK hKi true
    exact ⟨_, hd, d, rfl⟩
  · obtain ⟨d, hd⟩ := key K hK hKi false
    obtain ⟨d', hd'⟩ := hs hd
    exact absurd (congrArg Prod.snd (hc hd')) (by simp)
  · obtain ⟨d, hd⟩ := key K hK hKi true
    exact hs hd ⟨d, rfl⟩

end TopologyByExample.OpenProblems.Resolved.BiBernstein

end
