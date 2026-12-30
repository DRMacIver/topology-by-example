/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.Forcing.Certificates.Basic
import TopologyByExample.Forcing.Cichon.Thinning.Closure
import TopologyByExample.Spaces.BranchLimits
import TopologyByExample.Theorems.FunctionallyCountableScattered
import TopologyByExample.Forcing.Cohen.AlephTwo
import TopologyByExample.Forcing.Preservation.GCH
import all TopologyByExample.Cardinals.GchBaseConsistency
import TopologyByExample.Axioms.Independence.CH
import Mathlib.Tactic

/-!
# A consistent obstruction to infinite compact impartible spaces

We specialize the partition argument of Bregman, Šapirovskiĭ and Šostak,
*On partition of topological spaces* (1984), §§6–8, to compact Hausdorff spaces.
In the model obtained by adding ℵ₂ Cohen reals to a model of GCH, each compactum
has a partition into two sets whose compact subsets are scattered.

The cardinal recursion and the consistency argument adapt the proof patterns of
Forcing.Cichon.Thinning, Forcing.Sentences.Cardinals and Forcing.Preservation.GCH, by
Codex (OpenAI), Gemini (Google) and Claude (Anthropic) under David R. MacIver’s direction.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Function Topology Filter Cardinal
open TopologyByExample.Forcing.Thinning

namespace TopologyByExample.OpenProblems.Resolved.TbeOp3790

open PearlTopologyProceedings1

/-- Cardinal arithmetic used for the partition. -/
@[expose] public def Arithmetic : Prop :=
  (𝔠 : Cardinal.{0}) = aleph 2 ∧ ∀ κ : Cardinal.{0}, 𝔠 ≤ κ → 2 ^ κ ≤ Order.succ κ

variable {X : Type} [TopologicalSpace X] (L : (ℕ → X) → X)

private def Good (s : Set X) : Prop :=
  ∃ c : X → Bool, ∀ (F : Set X), IsClosed F → ∀ f : X → ℝ, ContinuousOn f F →
    ¬(f '' (F ∩ s)).Countable →
      ∀ b, ℵ₁ < #(f '' (F ∩ s ∩ {x | c x = b}))

private def Stable (s : Set X) : Prop :=
  ClosedUnder {L} s

private def Selects : Prop :=
  ∀ p, ClusterPt (L p) (map p atTop)

private theorem selected {p : ℕ → X} (hL : Selects L) {F : Set X} (hF : IsClosed F)
    {f : X → ℝ} (hf : ContinuousOn f F) (hp : ∀ n, p n ∈ F) {y : ℝ}
    (hy : Tendsto (f ∘ p) atTop (𝓝 y)) :
    L p ∈ F ∧ f (L p) = y := by
  have hmem : F ∈ map p atTop := mem_map.mpr (Eventually.of_forall hp)
  have h := hL p
  have ha := hF.closure_subset (h.mem_closure_of_mem F hmem)
  have : (𝓝 (L p) ⊓ map p atTop).NeBot := h
  refine ⟨ha, ?_⟩
  exact tendsto_nhds_unique
    ((hf _ ha).mono_left (le_inf inf_le_left (inf_le_right.trans (le_principal_iff.mpr hmem))))
    ((show Tendsto f (map p atTop) (𝓝 y) by rwa [tendsto_map'_iff]).mono_left inf_le_right)

private theorem large (hL : Selects L) {s : Set X} (hs : Stable L s) {F : Set X}
    (hF : IsClosed F) {f : X → ℝ} (hf : ContinuousOn f F)
    (hn : ¬(f '' (F ∩ s)).Countable) : 𝔠 ≤ #(f '' (F ∩ s)) := by
  have hcl : IsClosed (f '' (F ∩ s)) := by
    apply isClosed_of_closure_subset
    intro y hy
    obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hy
    choose p hp he using hu
    have h := selected L hL hF hf (fun n ↦ (hp n).1) (by
      rwa [show f ∘ p = u from funext he] : Tendsto (f ∘ p) atTop (𝓝 y))
    exact ⟨L p, ⟨h.1, hs L rfl p fun n ↦ (hp n).2⟩, h.2⟩
  obtain ⟨g, hg, -, hgi⟩ := hcl.exists_nat_bool_injection_of_not_countable hn
  exact (by simp : 𝔠 ≤ #(ℕ → Bool)).trans (mk_le_of_injective (f := fun x ↦
    (⟨g x, hg ⟨x, rfl⟩⟩ : ↥(f '' (F ∩ s)))) fun _ _ h ↦ hgi (congrArg Subtype.val h))

omit [TopologicalSpace X] in
private theorem color_family {I : Type} (A : I → Set X) (hI : #I ≤ 𝔠) :
    ∃ c : X → Bool, ∀ i, 𝔠 ≤ #(A i) → ∀ b, 𝔠 ≤ #↥(A i ∩ {x | c x = b}) := by
  let J := {i // 𝔠 ≤ #(A i)} × Bool × ℝ
  have hJ : #J ≤ 𝔠 := by
    rw [show J = _ from rfl, mk_prod, mk_prod, mk_real]
    simp only [lift_id]
    exact mul_le_of_le aleph0_le_continuum ((mk_subtype_le _).trans hI)
      (mul_le_of_le aleph0_le_continuum (mk_le_aleph0.trans aleph0_le_continuum) le_rfl)
  obtain ⟨d, hd, hA⟩ := exists_injective_mem_of_continuum hJ
    (fun j : J ↦ A j.1.val) fun j ↦ j.1.property
  let c := Function.extend d (fun j ↦ j.2.1) (fun _ ↦ false)
  have he (j : J) : c (d j) = j.2.1 := hd.extend_apply _ _ j
  refine ⟨c, fun i hi b ↦ mk_real.ge.trans ?_⟩
  let j (r : ℝ) : J := (⟨i, hi⟩, b, r)
  exact mk_le_of_injective (f := fun r ↦ (⟨d (j r), hA (j r), he (j r)⟩ :
    ↥(A i ∩ {x | c x = b}))) fun _ _ h ↦ congrArg (fun z : J ↦ z.2.2)
      (hd (congrArg Subtype.val h))

-- Lift a dense sequence of image values. Once the lifts and their values are known,
-- limits of the values determine the values at the chosen cluster points.
private theorem base (h : Arithmetic) (hL : Selects L) {s : Set X}
    (hs : Stable L s) (hc : #s ≤ 𝔠) : Good s := by
  have seq (q : ℕ → ℝ) (y : closure (range q)) :
      ∃ r : ℕ → ℕ, Tendsto (q ∘ r) atTop (𝓝 y.val) := by
    obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp y.property
    choose r hr using hu
    exact ⟨r, by rwa [show q ∘ r = u from funext hr]⟩
  choose r hr using seq
  let I := (ℕ → s) × (ℕ → ℝ)
  let w (i : I) (y : closure (range i.2)) := L fun n ↦ (i.1 (r i.2 y n)).val
  have hI : #I ≤ 𝔠 := by
    unfold I
    rw [mk_prod, ← power_def, ← power_def, mk_real, mk_nat, continuum_power_aleph0]
    simp only [lift_id]
    exact mul_le_of_le aleph0_le_continuum ((power_le_power_right hc).trans
      continuum_power_aleph0.le) le_rfl
  obtain ⟨c, hcol⟩ := color_family (fun i ↦ range (w i)) hI
  refine ⟨c, fun F hF f hf hn b ↦ ?_⟩
  let B := f '' (F ∩ s)
  have : Nonempty B := by
    by_contra h
    have := not_nonempty_iff.mp h
    exact hn (to_countable B)
  obtain ⟨d, hd⟩ := TopologicalSpace.exists_dense_seq B
  let q (n : ℕ) := (d n).val
  have hb : B ⊆ closure (range q) := by
    intro x hx
    have := image_closure_subset_closure_image continuous_subtypeVal
      (mem_image_of_mem Subtype.val (hd ⟨x, hx⟩))
    rwa [← range_comp] at this
  choose p hp he using fun n ↦ (d n).property
  let i : I := (fun n ↦ ⟨p n, (hp n).2⟩, q)
  have hw (y : closure (range q)) : w i y ∈ F ∩ s ∧ f (w i y) = y := by
    have t : Tendsto (f ∘ (p ∘ r q y)) atTop (𝓝 y.val) := by
      rw [← comp_assoc, show f ∘ p = q from funext he]
      exact hr q y
    obtain ⟨hm, hv⟩ := selected L hL hF hf (fun n ↦ (hp _).1) t
    exact ⟨⟨hm, hs L rfl _ fun n ↦ (hp _).2⟩, hv⟩
  have hsur : B ⊆ f '' range (w i) := fun x hx ↦
    ⟨_, mem_range_self (⟨x, hb hx⟩ : closure (range q)), (hw _).2⟩
  have hsize := (large L hL hs hF hf hn).trans ((mk_le_mk_of_subset hsur).trans mk_image_le)
  apply (show (ℵ₁ : Cardinal.{0}) < 𝔠 by rw [h.1]; exact aleph_lt_aleph.mpr (by norm_num)).trans_le
  apply (hcol i hsize b).trans
  refine mk_le_of_injective (f := fun x : ↥(range (w i) ∩ {x | c x = b}) ↦
    (⟨f x, x, ⟨?_, x.property.2⟩, rfl⟩ : f '' (F ∩ s ∩ {x | c x = b}))) ?_
  · obtain ⟨y, hy⟩ := x.property.1
    exact hy ▸ (hw y).1
  · intro x y hxy
    have e : f x = f y := congrArg Subtype.val hxy
    obtain ⟨a, ha⟩ := x.property.1
    obtain ⟨b, hb⟩ := y.property.1
    rw [← ha, ← hb, (hw a).2, (hw b).2] at e
    exact Subtype.ext (ha.symm.trans ((congrArg (w i) (Subtype.ext e)).trans hb))

private theorem small_chain {I : Type} [LinearOrder I] (A : I → Set ℝ)
    (hm : Monotone A) (hc : ∀ i, (A i).Countable) : #(⋃ i, A i) ≤ ℵ₁ := by
  by_contra! h
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp ((mk_ord_toType _).le.trans h.le)
  choose j hj using fun a ↦ mem_iUnion.mp (e a).property
  have co (i : I) : ∃ a, i ≤ j a := by
    by_contra! hh
    have hle : #((ℵ₁ : Cardinal.{0}).ord.ToType) ≤ #(A i) := by
      refine mk_le_of_injective (f := fun a ↦ (⟨(e a).val, hm (hh a).le (hj a)⟩ : A i)) ?_
      exact fun _ _ he ↦ e.injective (Subtype.ext (congrArg (Subtype.val : A i → ℝ) he))
    rw [mk_ord_toType] at hle
    exact aleph0_lt_aleph_one.not_ge (hle.trans (hc i).le_aleph0)
  have hsub : (⋃ i, A i) ⊆ ⋃ a, A (j a) := by
    refine iUnion_subset fun i ↦ ?_
    obtain ⟨a, ha⟩ := co i
    exact (hm ha).trans (subset_iUnion (fun k ↦ A (j k)) a)
  exact h.not_ge ((mk_le_mk_of_subset hsub).trans
    (Size.indexed aleph0_lt_aleph_one.le (mk_ord_toType _).le
      fun a ↦ (hc (j a)).le_aleph0.trans aleph0_lt_aleph_one.le))

-- Use the color at the first stage containing each point. Earlier stages than the
-- first uncountable image can remove at most ℵ₁ values from either color.
private theorem combine {I : Type} [LinearOrder I] [WellFoundedLT I]
    (A : I → Set X) (hA : ∀ i, Good (A i))
    (hlim : Countable I ∨ (Monotone A ∧ ∀ F, IsClosed F → ∀ f : X → ℝ, ContinuousOn f F →
      ¬(f '' (F ∩ ⋃ i, A i)).Countable → ℵ₁ < #(f '' (F ∩ ⋃ i, A i)))) :
    Good (⋃ i, A i) := by
  classical
  choose c hc using hA
  let first (x : X) (hx : x ∈ ⋃ i, A i) :=
    wellFounded_lt.min {i | x ∈ A i} (mem_iUnion.mp hx)
  let d (x : X) := if h : x ∈ ⋃ i, A i then c (first x h) x else false
  refine ⟨d, fun F hF f hf hn b ↦ ?_⟩
  let B (i : I) := f '' (F ∩ A i)
  have he : f '' (F ∩ ⋃ i, A i) = ⋃ i, B i := by rw [inter_iUnion, image_iUnion]
  have hb : Countable I ∨ Monotone B := hlim.imp_right fun h _ _ hij ↦
    image_mono (inter_subset_inter_right _ (h.1 hij))
  have hne : {i | ¬(B i).Countable}.Nonempty := by
    by_contra! he'
    have hc' (i : I) : (B i).Countable := by
      by_contra h
      exact (show i ∈ (∅ : Set I) by rw [← he']; exact h).elim
    rcases hlim with h | ⟨hm, hl⟩
    · exact hn (he.symm ▸ countable_iUnion hc')
    · have ht := hl F hF f hf hn
      rw [he] at ht
      exact ht.not_ge (small_chain B (hb.resolve_left (by
        intro h
        exact hn (he.symm ▸ countable_iUnion hc'))) hc')
  let i := wellFounded_lt.min _ hne
  have hi : ¬(B i).Countable := wellFounded_lt.min_mem _ hne
  have ht (j : Iio i) : (B j).Countable := by
    by_contra h
    exact wellFounded_lt.not_lt_min _ (show j.val ∈ {k | ¬(B k).Countable} from h) j.property
  let old := ⋃ j : Iio i, B j
  have hsmall : #old ≤ ℵ₁ := by
    rcases hb with h | h
    · exact (countable_iUnion ht).le_aleph0.trans aleph0_lt_aleph_one.le
    · exact small_chain (fun j : Iio i ↦ B j) (fun _ _ h' ↦ h h') ht
  by_contra! h
  refine (hc i F hF f hf hi b).not_ge ((mk_le_mk_of_subset ?_).trans
    (Size.union aleph0_lt_aleph_one.le hsmall h))
  rintro _ ⟨x, ⟨⟨hx, ha⟩, hx'⟩, rfl⟩
  have hm : x ∈ ⋃ j, A j := mem_iUnion.mpr ⟨i, ha⟩
  have hm' : x ∈ A (first x hm) := wellFounded_lt.min_mem {j | x ∈ A j} (mem_iUnion.mp hm)
  rcases lt_or_ge (first x hm) i with hlt | hle
  · exact Or.inl (mem_iUnion.mpr ⟨⟨_, hlt⟩, x, ⟨hx, hm'⟩, rfl⟩)
  have heq : first x hm = i := le_antisymm
    (le_of_not_gt (wellFounded_lt.not_lt_min _ (show i ∈ {j | x ∈ A j} from ha))) hle
  refine Or.inr ⟨x, ⟨⟨hx, hm⟩, ?_⟩, rfl⟩
  change d x = b
  simpa only [d, dite_eq_left hm, heq] using (show c i x = b from hx')

private theorem cofinal (h : Arithmetic) {κ : Cardinal.{0}} (hk : 𝔠 < κ)
    (hp : ¬κ ^ ℵ₀ ≤ κ) : ∃ a : ℕ → κ.ord.ToType, ∀ x, ∃ n, x ≤ a n := by
  by_contra! hn
  let A (i : κ.ord.ToType) := range (fun g : ℕ → Iio i ↦ fun n ↦ (g n).val)
  have ha (i) : #(A i) ≤ κ := by
    refine mk_range_le.trans ?_
    rw [← power_def, mk_nat]
    let μ := max 𝔠 #(Iio i)
    have hm : μ < κ := max_lt hk (initial_lt i)
    have h0 : ℵ₀ ≤ μ := aleph0_le_continuum.trans (le_max_left _ _)
    refine (power_le_power_right ((le_max_right _ _).trans (cantor μ).le)).trans ?_
    rw [← power_mul, mul_eq_left h0 h0 aleph0_pos.ne']
    exact (h.2 μ (le_max_left _ _)).trans (Order.succ_le_of_lt hm)
  have hs : Set.univ ⊆ ⋃ i, A i := by
    intro g _
    obtain ⟨i, hi⟩ := hn g
    exact mem_iUnion.mpr ⟨i, fun n ↦ ⟨g n, hi n⟩, rfl⟩
  apply hp
  have := (mk_le_mk_of_subset hs).trans
    (Size.indexed (aleph0_le_continuum.trans hk.le) (mk_ord_toType κ).le ha)
  rwa [mk_univ, ← power_def, mk_ord_toType, mk_nat] at this

-- Close off inside a stable set, then use the induction hypothesis for each initial
-- segment. At a cardinal with a larger countable power, take a countable union.
private theorem enlarge (h : Arithmetic) (hL : Selects L) (κ : Cardinal.{0}) (hk : 𝔠 ≤ κ)
    {Y s : Set X} (hY : Stable L Y) (hs : s ⊆ Y) (hsize : #s ≤ κ) :
    ∃ t ⊆ Y, #t ≤ κ ∧ s ⊆ t ∧ Good t := by
  classical
  induction κ using (wellFounded_lt (α := Cardinal.{0})).induction generalizing Y s with
  | h κ ih =>
    have h0 := aleph0_lt_continuum.trans_le hk
    by_cases hp : κ ^ ℵ₀ ≤ κ
    · obtain ⟨Z, hz, hzk, hsz, hcl⟩ := ClosedUnder.shrink hY hs hsize
        (by rw [mk_singleton]; exact one_lt_aleph0.le.trans h0.le) h0 hp
      refine ⟨Z, hz, hzk, hsz, ?_⟩
      rcases hk.eq_or_lt with rfl | hk
      · exact base L h hL hcl hzk
      obtain ⟨e⟩ := (Cardinal.le_def _ _).mp (hzk.trans (mk_ord_toType _).ge)
      let seed (i : κ.ord.ToType) := Subtype.val '' (e ⁻¹' Iic i)
      let d (i : κ.ord.ToType) := max 𝔠 #(Iic i)
      have hd (i) : d i < κ := max_lt hk (by
        simpa only [mk_ord_toType] using mk_Iic_lt i (by simp) (by
          rw [mk_ord_toType]; exact h0.le))
      have hd0 (i) : ℵ₀ ≤ d i := aleph0_le_continuum.trans (le_max_left _ _)
      have step (i : κ.ord.ToType) (p : Set X) (hp : p ⊆ Z) (hs : #p ≤ d i) :
          ∃ t ⊆ Z, #t ≤ d i ∧ p ⊆ t ∧ seed i ⊆ t ∧ Good t := by
        have hm : #(seed i) ≤ d i :=
          mk_image_le.trans ((mk_preimage_of_injective _ _ e.injective).trans (le_max_right _ _))
        obtain ⟨t, ht, ht', hsub, hg⟩ := ih _ (hd i) (le_max_left _ _) hcl
          (union_subset hp (show seed i ⊆ Z from fun _ ⟨x, _, hx⟩ ↦ hx ▸ x.property))
          (Size.union (hd0 i) hs hm)
        exact ⟨t, ht, ht', subset_union_left.trans hsub, subset_union_right.trans hsub, hg⟩
      choose! F hF using step
      let A : κ.ord.ToType → Set X := wellFounded_lt.fix
        fun i prev ↦ F i (⋃ j : Iio i, prev j.val j.property)
      have ha (i) : A i ⊆ Z ∧ #(A i) ≤ d i ∧ before A i ⊆ A i ∧ seed i ⊆ A i ∧ Good (A i) := by
        induction i using (wellFounded_lt (α := κ.ord.ToType)).induction with
        | h i hi =>
          have he : A i = F i (before A i) := WellFounded.fix_eq ..
          rw [he]
          refine hF i _ (iUnion_subset fun j ↦ (hi j.val j.property).1)
            (Size.indexed (hd0 i)
              ((mk_le_mk_of_subset Iio_subset_Iic_self).trans (le_max_right _ _)) fun j ↦
              (hi j.val j.property).2.1.trans ?_)
          exact max_le_max_left _ (mk_le_mk_of_subset (Iic_subset_Iic.mpr (le_of_lt j.property)))
      have hm : Monotone A := by
        intro i j hij
        rcases hij.eq_or_lt with rfl | hlt
        · exact le_rfl
        · exact fun x hx ↦ (ha j).2.2.1 (mem_iUnion.mpr ⟨⟨i, hlt⟩, hx⟩)
      have he : ⋃ i, A i = Z := by
        refine Subset.antisymm (iUnion_subset fun i ↦ (ha i).1) fun x hx ↦ ?_
        exact mem_iUnion.mpr ⟨e ⟨x, hx⟩, (ha _).2.2.2.1 ⟨⟨x, hx⟩,
          mem_preimage.mpr (mem_Iic.mpr (le_refl (e ⟨x, hx⟩))), rfl⟩⟩
      rw [← he]
      refine combine A (fun i ↦ (ha i).2.2.2.2) (.inr ⟨hm, ?_⟩)
      rw [he]
      exact fun _ hF _ hf hn ↦ lt_of_lt_of_le
        (by rw [h.1]; exact aleph_lt_aleph.mpr (by norm_num)) (large L hL hcl hF hf hn)
    · obtain ⟨a, ha⟩ := cofinal h (hk.lt_of_ne (by
        rintro rfl
        exact hp continuum_power_aleph0.le)) hp
      obtain ⟨e⟩ := (Cardinal.le_def _ _).mp (hsize.trans (mk_ord_toType _).ge)
      let seed (n : ℕ) := Subtype.val '' (e ⁻¹' Iic (a n))
      have aux (n) : ∃ t ⊆ Y, #t ≤ κ ∧ seed n ⊆ t ∧ Good t := by
        have hl : #(Iic (a n)) < κ := by
          simpa only [mk_ord_toType] using mk_Iic_lt (a n) (by simp) (by
            rw [mk_ord_toType]; exact h0.le)
        have hm : #(seed n) < κ :=
          mk_image_le.trans_lt ((mk_preimage_of_injective _ _ e.injective).trans_lt hl)
        have hl' : max 𝔠 #(seed n) < κ := max_lt (hk.lt_of_ne (by
          rintro rfl
          exact hp continuum_power_aleph0.le)) hm
        obtain ⟨t, ht, ht', hsub⟩ := ih _ hl' (le_max_left _ _) hY
          (show seed n ⊆ Y from fun _ ⟨x, _, hx⟩ ↦ hx ▸ hs x.property) (le_max_right _ _)
        exact ⟨t, ht, ht'.trans hl'.le, hsub⟩
      choose A hA hsize' hseed hgood using aux
      refine ⟨_, iUnion_subset hA, Size.indexed h0.le (mk_nat.le.trans h0.le) hsize', ?_,
        combine A hgood (.inl inferInstance)⟩
      intro x hx
      obtain ⟨n, hn⟩ := ha (e ⟨x, hx⟩)
      exact mem_iUnion.mpr ⟨n, hseed n ⟨⟨x, hx⟩, hn, rfl⟩⟩

-- In a minimal invariant compactum every orbit is dense. If it contains an isolated
-- point, injectivity makes all its points isolated.
private theorem invariant [CompactSpace X] [Nonempty X] [ScatteredSpace X] :
    ∃ K : Set X, K.Nonempty ∧ K.Finite ∧
      ∀ e : X → X, Continuous e → Injective e → MapsTo e K K := by
  let S : Set (Set X) := {K | IsClosed K ∧ K.Nonempty ∧
    ∀ e : X → X, Continuous e → Injective e → MapsTo e K K}
  have hu : Set.univ ∈ S := ⟨isClosed_univ, univ_nonempty, fun _ _ _ _ _ ↦ trivial⟩
  have hm : ∃ K, Minimal (· ∈ S) K := by
    refine (zorn_superset_nonempty S ?_ _ hu).imp fun _ h ↦ h.2
    intro C hCS hchain hne
    have : Nonempty C := hne.to_subtype
    have hd := (show IsChain (· ⊇ ·) C from hchain.symm).directedOn.directed_val
    refine ⟨⋂ c : C, c.val, ⟨isClosed_iInter fun c ↦ (hCS c.property).1, ?_, ?_⟩,
      fun c hc ↦ iInter_subset (fun d : C ↦ d.val) ⟨c, hc⟩⟩
    · exact IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed _
        hd (fun c ↦ (hCS c.property).2.1) (fun c ↦ (hCS c.property).1.isCompact)
        (fun c ↦ (hCS c.property).1)
    · exact fun e he hi _ hx ↦ mem_iInter.mpr fun c ↦
        (hCS c.property).2.2 e he hi (mem_iInter.mp hx c)
  obtain ⟨K, hK, hmin⟩ := hm
  obtain ⟨x, hx, U, hu, hU⟩ := ScatteredSpace.exists_isolated hK.2.1
  have iso (y) (hy : y ∈ K) : ∃ V ∈ 𝓝 y, V ∩ K ⊆ {y} := by
    let R := {z | ∃ e : X → X, Continuous e ∧ Injective e ∧ e y = z}
    have hr : R ⊆ K := by
      rintro _ ⟨e, he, hi, rfl⟩
      exact hK.2.2 e he hi hy
    have hs : closure R ∈ S := by
      refine ⟨isClosed_closure, ⟨y, subset_closure ⟨id, continuous_id, injective_id, rfl⟩⟩,
        fun e he hi ↦ MapsTo.closure ?_ he⟩
      rintro _ ⟨g, hg, hgi, rfl⟩
      exact ⟨e ∘ g, he.comp hg, hi.comp hgi, rfl⟩
    have hm : x ∈ closure R := hmin hs (closure_minimal hr hK.1) hx
    obtain ⟨_, hv, e, he, hi, rfl⟩ := mem_closure_iff_nhds.mp hm U hu
    have heq : e y = x := hU ⟨hv, hK.2.2 e he hi hy⟩
    refine ⟨e ⁻¹' U, he.continuousAt.preimage_mem_nhds (heq.symm ▸ hu), ?_⟩
    exact fun z hz ↦ hi ((show e z = x from hU ⟨hz.1, hK.2.2 e he hi hz.2⟩).trans heq.symm)
  choose! V hv hV using iso
  obtain ⟨t, ht, hcover⟩ := hK.1.isCompact.elim_nhds_subcover V hv
  refine ⟨K, hK.2.1, t.finite_toSet.subset ?_, hK.2.2⟩
  intro z hz
  obtain ⟨y, hy, hvy⟩ := mem_iUnion₂.mp (hcover hz)
  have hyK := ht y hy
  exact (show z = y from hV y hyK ⟨hvy, hz⟩) ▸ hy

private theorem no_copy [CompactSpace X] [T2Space X] (hg : Good (Set.univ : Set X))
    (hi : ∀ A : Set X, (∃ e : X → ↥A, IsEmbedding e) ∨ (∃ e : X → ↥(Aᶜ), IsEmbedding e)) :
    ScatteredSpace X := by
  obtain ⟨c, hc⟩ := hg
  have monochrome : ∃ (e : X → X) (b : Bool), IsEmbedding e ∧ ∀ x, c (e x) = b := by
    rcases hi {x | c x = true} with ⟨g, he⟩ | ⟨g, he⟩
    · exact ⟨Subtype.val ∘ g, true, IsEmbedding.subtypeVal.comp he, fun x ↦ (g x).property⟩
    · refine ⟨Subtype.val ∘ g, false, IsEmbedding.subtypeVal.comp he, fun x ↦ ?_⟩
      exact Bool.eq_false_iff.mpr (g x).property
  obtain ⟨e, b, he, hb⟩ := monochrome
  apply FunctionallyCountable.scattered
  intro f hf
  obtain ⟨G, hG⟩ := ContinuousMap.exists_extension (he.continuous.isClosedEmbedding he.injective)
    (⟨f, hf⟩ : C(X, ℝ))
  by_contra hn
  have hl : ¬(G '' (range e ∩ Set.univ)).Countable := by
    intro ht
    apply hn
    refine ht.mono ?_
    rintro _ ⟨x, rfl⟩
    exact ⟨e x, ⟨mem_range_self x, trivial⟩, DFunLike.congr_fun hG x⟩
  have hlarge := hc _ (isCompact_range he.continuous).isClosed G G.continuous.continuousOn hl (!b)
  have hem : range e ∩ Set.univ ∩ {x | c x = !b} = ∅ := by
    ext x
    simp only [mem_inter_iff, mem_range, mem_ofPred_eq, notMem_empty, iff_false]
    rintro ⟨⟨⟨x, rfl⟩, -⟩, h⟩
    simp [hb] at h
  rw [hem, image_empty] at hlarge
  simp at hlarge

/-- Under the indicated cardinal arithmetic no infinite compact Hausdorff space is impartible. -/
public theorem disproved (h : Arithmetic) : ¬ PearlC24InfiniteCompactImpartibleSpace := by
  rintro ⟨X, _, hX, hcomp, ht, hi⟩
  choose L hL using fun p : ℕ → X ↦ exists_clusterPt_of_compactSpace (map p atTop)
  have hs : Stable L Set.univ := fun _ _ _ _ ↦ trivial
  obtain ⟨t, ht', -, hu, hg⟩ := enlarge L h hL (max 𝔠 #X) (le_max_left _ _) hs
    Subset.rfl (mk_univ.le.trans (le_max_right _ _))
  rw [ht'.antisymm hu] at hg
  have := no_copy hg hi
  obtain ⟨K, hn, hfin, hinv⟩ := invariant (X := X)
  rcases hi K with ⟨e, he⟩ | ⟨e, he⟩
  · have := hfin.to_subtype
    exact (Infinite.of_injective e he.injective).false
  · obtain ⟨x, hx⟩ := hn
    have hj := IsEmbedding.subtypeVal.comp he
    exact (e x).property (hinv _ hj.continuous hj.injective hx)

open Forcing Forcing.ZFFormula

private def highGCH (M : Set ZFSet.{0}) [TransitiveModel M] : Prop :=
  ∀ κ ∈ M, IsCardinalIn M κ → aleph2In M ⊆ κ →
    HasInjectionIn M (TransitiveModel.powersetIn M κ) (cardSuccIn M κ)

private def sentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isCardSuccF 1 0)
      (.ex (.and (isCardSuccF 1 0)
        (.all (.imp (.and (isCardInF 0) (subset 1 0))
          (.ex (.ex (.and (isPowersetF 2 1)
            (.and (isCardSuccF 2 0) (hasInjectionF 1 0))))))))))))

private theorem read_sentence {M : Set ZFSet.{0}} [TransitiveModel M] :
    Satisfies M sentence ↔ highGCH M := by
  have ht := TransitiveModel.trans (M := M)
  have hw : ZFSet.omega ∈ M := TransitiveModel.omega_mem
  unfold Satisfies sentence
  constructor
  · rintro ⟨w, h₀, hw', a, h₁, ha, b, h₂, hb, h⟩ κ hk hc hs
    rw [realize_isOmega_iff ht h₀] at hw'
    simp only [envCons_zero] at hw'
    subst w
    rw [realize_isCardSuccF_omega rfl h₁] at ha
    simp only [envCons_zero] at ha
    subst a
    rw [realize_isCardSuccF_aleph1 rfl h₂] at hb
    simp only [envCons_zero] at hb
    subst b
    have hh := (realize_all _ _ _).mp h κ hk
    rw [realize_imp, realize_and, realize_isCardInF hk, realize_subset ht
      (by simpa using h₂)] at hh
    obtain ⟨p, hp, q, hq, hpow, hsucc, hinj⟩ := hh ⟨hc, hs⟩
    rw [realize_isPowersetF (by simpa using hk) (by simpa using hp)] at hpow
    rw [realize_isCardSuccF (by simpa using hk) hq] at hsucc
    rw [realize_hasInjectionF ht (by simpa using hp) hq] at hinj
    simp only [envCons_zero, envCons_succ] at hpow hsucc hinj
    rwa [hpow, hsucc] at hinj
  · intro h
    refine ⟨_, hw, (realize_isOmega_iff ht hw).mpr rfl, _, aleph1In_mem,
      (realize_isCardSuccF_omega rfl aleph1In_mem).mpr rfl, _, aleph2In_mem,
      (realize_isCardSuccF_aleph1 rfl aleph2In_mem).mpr rfl, ?_⟩
    rw [realize_all]
    intro κ hk
    rw [realize_imp, realize_and, realize_isCardInF hk, realize_subset ht
      (by simpa using aleph2In_mem (M := M))]
    rintro ⟨hc, hs⟩
    have hp := TransitiveModel.powersetIn_mem hk
    have hq := cardSuccIn_mem hk
    refine ⟨_, hp, _, hq, (realize_isPowersetF (by simpa using hk)
      (by simpa using hp)).mpr rfl, (realize_isCardSuccF (by simpa using hk) hq).mpr rfl,
      (realize_hasInjectionF ht (by simpa using hp) hq).mpr (h κ hk hc hs)⟩

private theorem faithful :
    Satisfies (Set.univ : Set ZFSet.{0}) (.and continuumEqAleph2Sentence sentence) ↔
      Arithmetic := by
  change (Satisfies Set.univ continuumEqAleph2Sentence ∧ Satisfies Set.univ sentence) ↔ _
  rw [satisfies_continuumEqAleph2Sentence_univ_iff, read_sentence, Arithmetic]
  refine and_congr_right fun h ↦ ?_
  rw [h]
  constructor
  · intro hp κ hk
    have hs : aleph2In Set.univ ⊆ κ.ord.toZFSet := by
      rw [aleph2In_univ, Ordinal.toZFSet_subset_toZFSet_iff, ← ord_aleph]
      exact ord_le_ord.mpr hk
    have hi := hp _ (Set.mem_univ _) (Cardinals.isCardinalIn_univ_ord_toZFSet κ) hs
    rw [hasInjectionIn_univ_iff, powersetIn_univ, ZFSet.card_powerset, cardSuccIn_univ,
      Ordinal.card_toZFSet, Ordinal.card_toZFSet, card_ord, card_ord] at hi
    exact hi
  · intro hp κ _ _ hs
    have hi := hasInjectionIn_of_subset (Set.mem_univ _ : aleph2In Set.univ ∈ Set.univ) hs
    rw [hasInjectionIn_univ_iff, card_aleph2In_univ] at hi
    rw [hasInjectionIn_univ_iff, powersetIn_univ, ZFSet.card_powerset, cardSuccIn_univ,
      Ordinal.card_toZFSet, card_ord]
    exact hp _ hi

private theorem preserved (M : CTM.{0}) (hg : GCHIn M.carrier)
    (P : ForcingPoset M.carrier) (hP : HasCCC M.carrier P)
    (hs : HasInjectionIn M.carrier P.P (aleph2In M.carrier))
    {G : Set ZFSet.{0}} (hG : IsGeneric P G) : highGCH (M.extend P hG).carrier := by
  have hsub : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  intro κ hk hc ha
  rw [ccc_aleph2In_eq M P hP hG] at ha
  have hw : ZFSet.omega ⊆ κ := fun x hx ↦ ha (omega_subset_alephNatIn 2 hx)
  have km : κ ∈ M.carrier := (isOrdinal_mem_genericExtension_iff hG hc.1).mp hk
  have kc : IsCardinalIn M.carrier κ :=
    ⟨hc.1, fun α hα hi ↦ hc.2 α hα (hi.mono hsub)⟩
  rw [ccc_cardSuccIn_eq M P hP hG km kc]
  exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem hk)
    (hsub (TransitiveModel.powersetIn_mem km)) (hsub (cardSuccIn_mem km))
    (forcing_powersetIn_bound_of_small M P hG km kc hw
      (hasInjectionIn_trans P.P_mem aleph2In_mem km hs
        (hasInjectionIn_of_subset aleph2In_mem ha))) ((hg κ km kc hw).mono hsub)

/-- Adding ℵ₂ Cohen reals over a model of GCH gives the arithmetic used above. -/
public noncomputable def consistent : ConsistentWithZFC Arithmetic where
  sentence := .and continuumEqAleph2Sentence sentence
  isSentence := rfl
  faithful := faithful
  model := by
    obtain ⟨M, -, hg, -⟩ := exists_ctm_constructible.{0}
    let P := cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem
    obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
    refine ⟨M.extend P hG, satisfies_continuumEqAleph2Sentence_iff.mpr
      (cohenPoset_aleph2_cardinal_axioms M hg hG).1, read_sentence.mpr ?_⟩
    exact preserved M hg P (cohenPoset_hasCCC aleph2In_mem)
      (hasInjectionIn_cohenPoset_card aleph2In_mem isCardinalIn_aleph2In
        (omega_subset_alephNatIn 2)) hG

end TopologyByExample.OpenProblems.Resolved.TbeOp3790
