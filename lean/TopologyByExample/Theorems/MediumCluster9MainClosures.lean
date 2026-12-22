/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ChenDcpo
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CorkscrewDispersionTreeRudin
public import TopologyByExample.Spaces.FedorchukSpine
public import TopologyByExample.Spaces.GoodManifoldPart05
public import TopologyByExample.Spaces.HewittCondensedBernsteinCone
public import TopologyByExample.Spaces.HewittCondensedBernsteinNiemytzki
public import TopologyByExample.Spaces.HewittCondensedComb
public import TopologyByExample.Spaces.HewittCondensedLongPlank
public import TopologyByExample.Spaces.HewittTPDRudinBernstein
public import TopologyByExample.Spaces.JiaDcpo
public import TopologyByExample.Spaces.SierpinskiCircle
public import TopologyByExample.Spaces.SparseGapGrid
public import TopologyByExample.Theorems.CorkscrewMillerMainClosures
public import TopologyByExample.Theorems.DispersionFedorchukMainClosures
public import TopologyByExample.Theorems.ManyOriginsCardinality
import TopologyByExample.Spaces.ChenScott
import Mathlib.Tactic.TypeStar

/-!
# Main-property closures for medium cluster 9 base spaces

This file proves minimal asserted main-property theorems closing unknown main-property cells across
the 16 base spaces in medium cluster 9.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Theorems.MediumCluster9MainClosures

/-! ### Shared helpers -/

/-- A topological space with an isolated point is of second category. -/
private theorem not_isMeagre_univ_of_isolated {X : Type*} [TopologicalSpace X] {x : X}
    (hx : IsOpen ({x} : Set X)) : ¬IsMeagre (univ : Set X) := by
  intro hm
  rw [isMeagre_iff_countable_union_isNowhereDense] at hm
  obtain ⟨S, hSnd, _, hcov⟩ := hm
  obtain ⟨A, hAS, hxA⟩ := mem_sUnion.mp (hcov (mem_univ x))
  have hsub : ({x} : Set X) ⊆ interior (closure A) :=
    interior_maximal (singleton_subset_iff.mpr (subset_closure hxA)) hx
  rw [hSnd A hAS] at hsub
  exact hsub rfl

/-- If `SpecLE x y` in a topological space, there is a continuous path from `x` to `y`
staying in `{x, y}`. -/
private theorem joinedIn_of_specLE {X : Type*} [TopologicalSpace X] {U : Set X} {x y : X}
    (hx : x ∈ U) (hy : y ∈ U) (hxy : SpecLE x y) : JoinedIn U x y := by
  let f : unitInterval → X := fun t ↦ if t = 0 then x else y
  have hf_cont : Continuous f := by
    rw [continuous_def]
    intro W hW
    by_cases hxw : x ∈ W
    · have hyw : y ∈ W := (specLE_iff_forall_isOpen.mp hxy) W hW hxw
      have : f ⁻¹' W = univ := by
        ext t; simp only [mem_preimage, mem_univ, iff_true, f]
        split_ifs <;> assumption
      rw [this]; exact isOpen_univ
    · by_cases hyw : y ∈ W
      · have : f ⁻¹' W = ({(0 : unitInterval)} : Set unitInterval)ᶜ := by
          ext t; simp only [mem_preimage, mem_compl_iff, mem_singleton_iff, f]
          split_ifs with h <;> simp [h, hxw, hyw]
        rw [this]; exact isClosed_singleton.isOpen_compl
      · have : f ⁻¹' W = ∅ := by
          ext t; simp only [mem_preimage, mem_empty_iff_false, iff_false, f]
          split_ifs <;> assumption
        rw [this]; exact isOpen_empty
  refine ⟨⟨⟨f, hf_cont⟩, by simp [f], by simp [f]⟩, fun t ↦ ?_⟩
  dsimp only [Path.coe_mk', ContinuousMap.coe_mk, f]
  split_ifs <;> assumption

/-- If a hyperconnected space can be partitioned into two disjoint sets that both meet every
nonempty open set, then the space is not biconnected. -/
private theorem not_biconnectedSpace_of_two_dense {X : Type*} [TopologicalSpace X]
    [PreirreducibleSpace X] (S : Set X)
    (hS : ∀ U : Set X, IsOpen U → U.Nonempty → (U ∩ S).Nonempty)
    (hSc : ∀ U : Set X, IsOpen U → U.Nonempty → (U ∩ Sᶜ).Nonempty)
    (hS2 : ¬S.Subsingleton) (hSc2 : ¬Sᶜ.Subsingleton) : ¬BiconnectedSpace X := by
  intro hb
  have hpre : ∀ T : Set X, (∀ U : Set X, IsOpen U → U.Nonempty → (U ∩ T).Nonempty) →
      IsPreconnected T := by
    intro T hT U V hU hV hcov hTU hTV
    have hUn : U.Nonempty := ⟨hTU.choose, hTU.choose_spec.2⟩
    have hVn : V.Nonempty := ⟨hTV.choose, hTV.choose_spec.2⟩
    have hUV : (U ∩ V).Nonempty := by
      obtain ⟨z, _, hzU, hzV⟩ :=
        PreirreducibleSpace.isPreirreducible_univ U V hU hV
          ⟨hUn.choose, mem_univ _, hUn.choose_spec⟩
          ⟨hVn.choose, mem_univ _, hVn.choose_spec⟩
      exact ⟨z, hzU, hzV⟩
    obtain ⟨w, ⟨hwU, hwV⟩, hwT⟩ := hT (U ∩ V) (hU.inter hV) hUV
    exact ⟨w, hwT, hwU, hwV⟩
  rcases hb.partition_subsingleton S Sᶜ (hpre S hS) (hpre Sᶜ hSc) disjoint_compl_right
      (union_compl_self S) with h | h
  · exact hS2 h
  · exact hSc2 h

/-! ### 1. Double ultrafilter (`TopologyByExample.DoubleUltrafilter.Space`) -/

section DoubleUltrafilter

open TopologyByExample.DoubleUltrafilter

/-- The double ultrafilter space is separable: the principal ultrafilters on one sheet are dense. -/
theorem doubleUltrafilter_separableSpace : SeparableSpace DoubleUltrafilter.Space := by
  refine ⟨range (fun n : ℕ ↦ WithOrigins.chart false (pure n)), countable_range _, ?_⟩
  rw [dense_iff_inter_open]
  intro U hU ⟨x, hx⟩
  obtain ⟨u, i, rfl⟩ := WithOrigins.exists_mk x
  have hUi : IsOpen (WithOrigins.chart i ⁻¹' U) :=
    hU.preimage (WithOrigins.isOpenEmbedding_chart i).continuous
  have hne : (WithOrigins.chart i ⁻¹' U).Nonempty := ⟨u, hx⟩
  obtain ⟨y, hyU, ⟨n, rfl⟩⟩ := denseRange_pure.inter_open_nonempty _ hUi hne
  have hne_pt : (pure n : Ultrafilter ℕ) ≠ point := fun h ↦
    point_notMem_range_pure ⟨n, h⟩
  have hchart : WithOrigins.chart false (pure n) = WithOrigins.chart i (pure n) :=
    WithOrigins.mk_eq_mk_of_ne hne_pt false i
  exact ⟨WithOrigins.chart false (pure n), hchart.symm ▸ hyU, mem_range_self n⟩

/-- The double ultrafilter space has cardinality at most `2 ^ 𝔠`. -/
theorem doubleUltrafilter_card_le : #DoubleUltrafilter.Space ≤ 2 ^ 𝔠 := by
  have hsurj : Function.Surjective
      (fun p : Ultrafilter ℕ × Bool ↦ (WithOrigins.chart p.2 p.1 : DoubleUltrafilter.Space)) := by
    intro x
    obtain ⟨u, i, rfl⟩ := WithOrigins.exists_mk x
    exact ⟨(u, i), rfl⟩
  have hle : #DoubleUltrafilter.Space ≤ #(Ultrafilter ℕ × Bool) :=
    Cardinal.mk_le_of_surjective hsurj
  have hult : #(Ultrafilter ℕ) ≤ 2 ^ 𝔠 := by
    have hinj : Function.Injective (fun u : Ultrafilter ℕ ↦ (u : Filter ℕ).sets) := by
      intro u v h
      ext s
      exact Set.ext_iff.mp h s
    calc #(Ultrafilter ℕ) ≤ #(Set (Set ℕ)) := Cardinal.mk_le_of_injective hinj
      _ = (2 : Cardinal) ^ ((2 : Cardinal) ^ ℵ₀) := by simp only [mk_set, mk_eq_aleph0,
          two_power_aleph0]
      _ = 2 ^ 𝔠 := by rw [Cardinal.two_power_aleph0]
  calc #DoubleUltrafilter.Space ≤ #(Ultrafilter ℕ × Bool) := hle
    _ = #(Ultrafilter ℕ) * 2 := by simp only [mk_prod, lift_eq_id, id_eq, mk_fintype,
        Fintype.card_bool, Nat.cast_ofNat]
    _ ≤ (2 ^ 𝔠) * 2 := by gcongr
    _ ≤ (2 ^ 𝔠) * (2 ^ 𝔠) := by
      gcongr
      calc (2 : Cardinal) = 2 ^ (1 : Cardinal) := (power_one 2).symm
        _ ≤ 2 ^ 𝔠 := Cardinal.power_le_power_left (by norm_num) (by
            exact le_trans (by norm_num : (1 : Cardinal) ≤ ℵ₀) Cardinal.aleph0_le_continuum)
    _ = 2 ^ 𝔠 := Cardinal.mul_eq_self (le_trans Cardinal.aleph0_le_continuum
        (Cardinal.cantor 𝔠).le)

/-- The double ultrafilter space is totally disconnected. -/
theorem doubleUltrafilter_totallyDisconnectedSpace :
    TotallyDisconnectedSpace DoubleUltrafilter.Space where
  isTotallyDisconnected_univ := by
    intro S _ hS
    have hproj : (WithOrigins.proj '' S).Subsingleton :=
      TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _)
        (hS.image _ WithOrigins.continuous_proj.continuousOn)
    intro x hx y hy
    have hpeq : WithOrigins.proj x = WithOrigins.proj y :=
      hproj (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
    obtain ⟨u, i, rfl⟩ := WithOrigins.exists_mk x
    obtain ⟨v, j, rfl⟩ := WithOrigins.exists_mk y
    simp only [WithOrigins.proj_mk] at hpeq
    subst hpeq
    by_cases hup : u = point
    · subst hup
      by_cases hij : i = j
      · subst hij; rfl
      · exfalso
        have hsub : S ⊆ {WithOrigins.chart false point, WithOrigins.chart true point} := by
          intro z hz
          obtain ⟨w, k, rfl⟩ := WithOrigins.exists_mk z
          have hw : w = point := by
            have := hproj (mem_image_of_mem _ hz) (mem_image_of_mem _ hx)
            simpa only [WithOrigins.proj_mk] using this
          subst hw
          cases k <;> simp
        have hcov : S ⊆ range (WithOrigins.chart false) ∪ range (WithOrigins.chart true) := by
          intro z hz
          rcases hsub hz with rfl | rfl
          · exact Or.inl (mem_range_self _)
          · exact Or.inr (mem_range_self _)
        have hne1 : (S ∩ range (WithOrigins.chart false)).Nonempty := by
          cases i
          · exact ⟨_, hx, mem_range_self _⟩
          · cases j
            · exact ⟨_, hy, mem_range_self _⟩
            · exact (hij rfl).elim
        have hne2 : (S ∩ range (WithOrigins.chart true)).Nonempty := by
          cases i
          · cases j
            · exact (hij rfl).elim
            · exact ⟨_, hy, mem_range_self _⟩
          · exact ⟨_, hx, mem_range_self _⟩
        obtain ⟨z, hzS, ⟨a, ha⟩, ⟨b, hb⟩⟩ :=
          hS _ _ (WithOrigins.isOpen_range_chart false) (WithOrigins.isOpen_range_chart true)
            hcov hne1 hne2
        rcases hsub hzS with rfl | rfl
        · have hb' : b = point := by
            have := congrArg WithOrigins.proj hb
            simpa only [WithOrigins.chart_apply, WithOrigins.proj_mk] using this
          subst hb'
          exact Bool.false_ne_true ((WithOrigins.mk_eq_mk_iff.mp hb).2 rfl).symm
        · have ha' : a = point := by
            have := congrArg WithOrigins.proj ha
            simpa only [WithOrigins.chart_apply, WithOrigins.proj_mk] using this
          subst ha'
          exact Bool.false_ne_true ((WithOrigins.mk_eq_mk_iff.mp ha).2 rfl)
    · exact WithOrigins.mk_eq_mk_of_ne hup i j

/-- The double ultrafilter space is not locally connected. -/
theorem doubleUltrafilter_not_locallyConnectedSpace :
    ¬LocallyConnectedSpace DoubleUltrafilter.Space := by
  intro hlc
  have htd := doubleUltrafilter_totallyDisconnectedSpace
  obtain ⟨U, ⟨hUo, hUmem, hUconn⟩, _⟩ :=
    (LocallyConnectedSpace.open_connected_basis
      (WithOrigins.chart false point : DoubleUltrafilter.Space)).mem_iff.mp univ_mem
  have hsub : U.Subsingleton :=
    htd.isTotallyDisconnected_univ U (subset_univ _) hUconn.isPreconnected
  have hsing : U = {WithOrigins.chart false point} :=
    Subset.antisymm (fun y hy ↦ hsub hy hUmem) (singleton_subset_iff.mpr hUmem)
  have hopen_pt : IsOpen ({point} : Set (Ultrafilter ℕ)) := by
    have hpre := hUo.preimage (WithOrigins.isOpenEmbedding_chart false).continuous
    have heq : WithOrigins.chart false ⁻¹' U = {point} := by
      ext u
      rw [mem_preimage, hsing, mem_singleton_iff, mem_singleton_iff]
      exact (WithOrigins.isOpenEmbedding_chart false).injective.eq_iff
    rwa [heq] at hpre
  obtain ⟨_, hmem, ⟨n, rfl⟩⟩ := denseRange_pure.inter_open_nonempty _ hopen_pt ⟨point, rfl⟩
  exact point_notMem_range_pure ⟨n, hmem⟩

/-- In the double ultrafilter space, the closure of any open set is the pullback of the closure
of its intersection with the `false` sheet. -/
private theorem doubleUltrafilter_closure_open_eq {U : Set DoubleUltrafilter.Space}
    (hU : IsOpen U) :
    closure U = WithOrigins.proj ⁻¹' closure (WithOrigins.chart false ⁻¹' U) := by
  have hpoint_acc : ∀ V : Set (Ultrafilter ℕ), IsOpen V →
      closure (V \ {point}) = closure V := by
    intro V hV
    apply Subset.antisymm (closure_mono sdiff_subset)
    intro u hu
    rw [mem_closure_iff] at hu ⊢
    intro W hW huW
    obtain ⟨v, hvW, hvV⟩ := hu W hW huW
    by_cases hvp : v = point
    · subst hvp
      obtain ⟨_, ⟨hvW', hvV'⟩, ⟨n, rfl⟩⟩ :=
        denseRange_pure.inter_open_nonempty _ (hW.inter hV) ⟨point, hvW, hvV⟩
      exact ⟨pure n, hvW', hvV', fun h ↦ point_notMem_range_pure ⟨n, h⟩⟩
    · exact ⟨v, hvW, hvV, hvp⟩
  have hsheet_cl : ∀ i : Bool,
      closure (WithOrigins.chart i ⁻¹' U) = closure (WithOrigins.chart false ⁻¹' U) := by
    intro i
    have hi : IsOpen (WithOrigins.chart i ⁻¹' U) :=
      hU.preimage (WithOrigins.isOpenEmbedding_chart i).continuous
    have hf : IsOpen (WithOrigins.chart false ⁻¹' U) :=
      hU.preimage (WithOrigins.isOpenEmbedding_chart false).continuous
    rw [← hpoint_acc _ hi, ← hpoint_acc _ hf]
    congr 1
    ext u
    simp only [Set.mem_sdiff, mem_preimage, mem_singleton_iff]
    constructor <;> rintro ⟨hu, hne⟩
    · have hch : WithOrigins.chart false u = WithOrigins.chart i u :=
        WithOrigins.mk_eq_mk_of_ne hne false i
      exact ⟨hch.symm ▸ hu, hne⟩
    · have hch : WithOrigins.chart i u = WithOrigins.chart false u :=
        WithOrigins.mk_eq_mk_of_ne hne i false
      exact ⟨hch.symm ▸ hu, hne⟩
  ext x
  obtain ⟨u, i, rfl⟩ := WithOrigins.exists_mk x
  simp only [mem_preimage, WithOrigins.proj_mk]
  rw [← hsheet_cl i]
  simp only [mem_closure_iff]
  constructor
  · intro hx W hW huW
    have hW' : IsOpen (WithOrigins.chart i '' W : Set DoubleUltrafilter.Space) :=
      (WithOrigins.isOpenEmbedding_chart i).isOpenMap _ hW
    obtain ⟨y, ⟨v, hvW, rfl⟩, hyU⟩ := hx _ hW' ⟨u, huW, rfl⟩
    exact ⟨v, hvW, hyU⟩
  · intro hu W hW hxW
    have hW' : IsOpen (WithOrigins.chart i ⁻¹' W) :=
      hW.preimage (WithOrigins.isOpenEmbedding_chart i).continuous
    obtain ⟨v, hvW, hvU⟩ := hu _ hW' hxW
    exact ⟨WithOrigins.chart i v, hvW, hvU⟩

/-- The double ultrafilter space is extremally disconnected. -/
theorem doubleUltrafilter_extremallyDisconnected :
    ExtremallyDisconnected DoubleUltrafilter.Space where
  open_closure U hU := by
    rw [doubleUltrafilter_closure_open_eq hU]
    have : ExtremallyDisconnected (Ultrafilter ℕ) := StoneCechNaturals.extremallyDisconnected
    exact (ExtremallyDisconnected.open_closure _
      (hU.preimage (WithOrigins.isOpenEmbedding_chart false).continuous)).preimage
      WithOrigins.continuous_proj

/-- The double ultrafilter space is not semiregular. -/
theorem doubleUltrafilter_not_semiregularSpace :
    ¬SemiregularSpace DoubleUltrafilter.Space := by
  intro hsr
  have := doubleUltrafilter_extremallyDisconnected
  obtain ⟨V, hVreg, hVmem, hVsub⟩ :=
    hsr.isTopologicalBasis.isOpen_iff.mp (WithOrigins.isOpen_range_chart false)
      (WithOrigins.chart false point) (mem_range_self _)
  have hVopen : IsOpen V := by
    rw [← hVreg]; exact isOpen_interior
  have htrue_cl : WithOrigins.chart true point ∈ closure V := by
    rw [doubleUltrafilter_closure_open_eq hVopen, mem_preimage, WithOrigins.chart_apply,
      WithOrigins.proj_mk]
    exact subset_closure hVmem
  have hcl_open : IsOpen (closure V) := ExtremallyDisconnected.open_closure V hVopen
  have htrue_V : WithOrigins.chart true point ∈ V := by
    rw [← hVreg, hcl_open.interior_eq]
    exact htrue_cl
  obtain ⟨u, hu⟩ := hVsub htrue_V
  have hu' : u = point := by
    have := congrArg WithOrigins.proj hu
    simpa only [WithOrigins.chart_apply, WithOrigins.proj_mk] using this
  subst hu'
  exact Bool.false_ne_true ((WithOrigins.mk_eq_mk_iff.mp hu).2 rfl)

/-- The double ultrafilter space is of second category: it has an isolated point. -/
theorem doubleUltrafilter_secondCategory :
    ¬IsMeagre (univ : Set DoubleUltrafilter.Space) := by
  apply not_isMeagre_univ_of_isolated (x := WithOrigins.chart false (pure 0))
  have hopen : IsOpen ({pure 0} : Set (Ultrafilter ℕ)) := by
    have : ({pure 0} : Set (Ultrafilter ℕ)) = {u | ({0} : Set ℕ) ∈ u} := by
      ext u
      simp only [mem_singleton_iff, Set.mem_ofPred_eq]
      constructor
      · rintro rfl; simp only [Ultrafilter.mem_pure, mem_singleton_iff]
      · intro h
        ext s
        simp only [Ultrafilter.mem_pure]
        constructor
        · intro hs
          by_contra h0
          have hempty : (∅ : Set ℕ) ∈ u := by
            have hinter := u.inter_sets h hs
            have : ({0} ∩ s : Set ℕ) = ∅ := by
              ext n; simp only [mem_inter_iff, mem_singleton_iff, mem_empty_iff_false, iff_false]
              rintro ⟨rfl, hn⟩; exact h0 hn
            rwa [this] at hinter
          exact u.empty_notMem hempty
        · intro h0
          exact u.sets_of_superset h (singleton_subset_iff.mpr h0)
    rw [this]
    exact ultrafilter_isOpen_basic {0}
  simpa only [image_singleton] using (WithOrigins.isOpenEmbedding_chart false).isOpenMap _ hopen

end DoubleUltrafilter

/-! ### 2. Sierpiński circle (`TopologyByExample.SierpinskiCircle`) -/

section SierpinskiCircle

open TopologyByExample.SierpinskiCircle

/-- The Sierpiński circle has the cardinality of the continuum. -/
theorem sierpinskiCircle_card_eq : #SierpinskiCircle = 𝔠 := by
  let e : SierpinskiCircle ≃ Option Circle :=
    { toFun := fun
        | dup => none
        | of z => some z
      invFun := fun
        | none => dup
        | some z => of z
      left_inv := fun x ↦ by cases x <;> rfl
      right_inv := fun x ↦ by cases x <;> rfl }
  rw [Cardinal.mk_congr e, Cardinal.mk_option]
  have hcircle : #Circle = 𝔠 := by
    apply le_antisymm
    · calc #Circle ≤ #ℂ := Cardinal.mk_subtype_le _
        _ = 𝔠 := Cardinal.mk_complex
    · have hinj : Function.Injective (fun t : Ioo (0 : ℝ) 1 ↦ Circle.exp t.val) := by
        intro a b h
        have harg := Circle.exp_eq_exp.mp h
        obtain ⟨k, hk⟩ := harg
        have hlt : |(a.val - b.val : ℝ)| < 1 :=
          abs_sub_lt_iff.mpr ⟨by linarith [a.property.1, a.property.2, b.property.1, b.property.2],
            by linarith [a.property.1, a.property.2, b.property.1, b.property.2]⟩
        have hpi : (1 : ℝ) < 2 * Real.pi := by linarith [Real.two_le_pi]
        have hk0 : k = 0 := by
          by_contra hk0
          have habs : (1 : ℝ) ≤ |(k : ℝ)| := by exact_mod_cast Int.one_le_abs hk0
          have : (1 : ℝ) < |(k : ℝ) * (2 * Real.pi)| := by
            rw [abs_mul, abs_of_pos (by positivity : (0 : ℝ) < 2 * Real.pi)]
            nlinarith
          have heq : (a.val - b.val : ℝ) = k * (2 * Real.pi) := by linarith
          linarith [heq ▸ hlt]
        subst hk0
        have hk' : (a.val : ℝ) = b.val + 0 := by simpa only [add_zero, Int.cast_zero,
            zero_mul] using hk
        exact Subtype.ext (by linarith)
      calc 𝔠 = #(Ioo (0 : ℝ) 1) := (Cardinal.mk_Ioo_real zero_lt_one).symm
        _ ≤ #Circle := Cardinal.mk_le_of_injective hinj
  rw [hcircle, Cardinal.add_one_eq Cardinal.aleph0_le_continuum]

/-- The Sierpiński circle is second countable. -/
theorem sierpinskiCircle_secondCountable : SecondCountableTopology SierpinskiCircle := by
  obtain ⟨B, hBc, _, hB⟩ := TopologicalSpace.exists_countable_basis Circle
  let B' : Set (Set SierpinskiCircle) :=
    (fun U ↦ of '' U) '' B ∪ (fun U ↦ insert dup (of '' U)) '' {U ∈ B | (-1 : Circle) ∈ U}
  have hB'c : B'.Countable := (hBc.image _).union ((hBc.mono (sep_subset B _)).image _)
  have hB'open : ∀ V ∈ B', IsOpen V := by
    rintro _ (⟨U, hUB, rfl⟩ | ⟨U, ⟨hUB, hm1⟩, rfl⟩)
    · exact isOpenEmbedding_of.isOpenMap _ (hB.isOpen hUB)
    · rw [SierpinskiCircle.isOpen_iff]
      refine ⟨?_, fun _ ↦ Or.inr ⟨-1, hm1, rfl⟩⟩
      have : of ⁻¹' insert dup (of '' U) = U := by
        ext z; simp only [mem_preimage, mem_insert_iff, reduceCtorEq, mem_image,
            of_injective.eq_iff, exists_eq_right, false_or]
      rw [this]
      exact hB.isOpen hUB
  refine ⟨⟨B', hB'c, ?_⟩⟩
  refine (TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds hB'open ?_).eq_generateFrom
  intro x U hxU hU
  rw [SierpinskiCircle.isOpen_iff] at hU
  cases x with
  | of z =>
    obtain ⟨V, hVB, hzV, hVU⟩ := hB.isOpen_iff.mp hU.1 z hxU
    refine ⟨of '' V, Or.inl ⟨V, hVB, rfl⟩, ⟨z, hzV, rfl⟩, ?_⟩
    rintro _ ⟨w, hw, rfl⟩
    exact hVU hw
  | dup =>
    have hm1 : of (-1) ∈ U := hU.2 hxU
    obtain ⟨V, hVB, hm1V, hVU⟩ := hB.isOpen_iff.mp hU.1 (-1) hm1
    refine ⟨insert dup (of '' V), Or.inr ⟨V, ⟨hVB, hm1V⟩, rfl⟩, Or.inl rfl, ?_⟩
    rintro w (rfl | ⟨z, hz, rfl⟩)
    · exact hxU
    · exact hVU hz

/-- Preimage of a compact set in `Circle` under `retract` is compact in `SierpinskiCircle`. -/
private theorem sierpinskiCircle_isCompact_preimage_retract {C : Set Circle} (hC : IsCompact C) :
    IsCompact (retract ⁻¹' C) := by
  rw [isCompact_iff_finite_subcover]
  intro ι U hUo hcov
  classical
  have hcovC : C ⊆ ⋃ i, of ⁻¹' U i := by
    intro z hz
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (show of z ∈ retract ⁻¹' C from hz))
    exact mem_iUnion.mpr ⟨i, hi⟩
  obtain ⟨t, ht⟩ := hC.elim_finite_subcover (fun i ↦ of ⁻¹' U i)
    (fun i ↦ (SierpinskiCircle.isOpen_iff.mp (hUo i)).1) hcovC
  by_cases hdup : dup ∈ retract ⁻¹' C
  · obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov hdup)
    refine ⟨insert i₀ t, fun x hx ↦ ?_⟩
    cases x with
    | dup => exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
    | of z =>
      obtain ⟨i, hi, hzi⟩ := mem_iUnion₂.mp (ht hx)
      exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_of_mem hi, hzi⟩
  · refine ⟨t, fun x hx ↦ ?_⟩
    cases x with
    | dup => exact (hdup hx).elim
    | of z =>
      obtain ⟨i, hi, hzi⟩ := mem_iUnion₂.mp (ht hx)
      exact mem_iUnion₂.mpr ⟨i, hi, hzi⟩

/-- The Sierpiński circle is locally compact. -/
theorem sierpinskiCircle_locallyCompactSpace : LocallyCompactSpace SierpinskiCircle := by
  refine ⟨fun x s hs ↦ ?_⟩
  obtain ⟨U, hUsub, hUo, hxU⟩ := mem_nhds_iff.mp hs
  cases x with
  | of z =>
    obtain ⟨K, hKc, hKmem, hKsub⟩ :=
      exists_compact_subset ((SierpinskiCircle.isOpen_iff.mp hUo).1) hxU
    refine ⟨of '' K, ?_, (image_mono hKsub).trans ((image_preimage_subset _ _).trans hUsub),
      hKc.image continuous_of⟩
    exact (isOpenEmbedding_of.map_nhds_eq z) ▸
      Filter.image_mem_map (mem_interior_iff_mem_nhds.mp hKmem)
  | dup =>
    have hUo' := SierpinskiCircle.isOpen_iff.mp hUo
    obtain ⟨K, hKc, hKmem, hKsub⟩ := exists_compact_subset hUo'.1 (hUo'.2 hxU)
    refine ⟨retract ⁻¹' K, ?_, ?_, sierpinskiCircle_isCompact_preimage_retract hKc⟩
    · exact continuous_retract.continuousAt.preimage_mem_nhds (mem_interior_iff_mem_nhds.mp hKmem)
    · intro w hw
      cases w with
      | dup => exact hUsub hxU
      | of z => exact hUsub (hKsub hw)

/-- The Sierpiński circle is coherent: the intersection of two compact saturated sets is compact. -/
theorem sierpinskiCircle_coherentSpace : CoherentSpace SierpinskiCircle where
  isCompact_inter K₁ K₂ hK₁ hS₁ hK₂ hS₂ := by
    have hC₁ : IsCompact (retract '' K₁) := hK₁.image continuous_retract
    have hC₂ : IsCompact (retract '' K₂) := hK₂.image continuous_retract
    have hC12 : IsCompact (retract '' K₁ ∩ retract '' K₂) := hC₁.inter_right hC₂.isClosed
    have hsat : ∀ K : Set SierpinskiCircle, IsSaturated K → dup ∈ K → of (-1) ∈ K := by
      intro K hS hdup
      rw [← hS]
      exact mem_saturation_iff.mpr ⟨dup, hdup, specLE_iff_forall_isOpen.mpr fun U hU hdu ↦
        (SierpinskiCircle.isOpen_iff.mp hU).2 hdu⟩
    by_cases hdup : dup ∈ K₁ ∩ K₂
    · have heq : K₁ ∩ K₂ = retract ⁻¹' (retract '' K₁ ∩ retract '' K₂) := by
        ext x
        constructor
        · intro ⟨hx₁, hx₂⟩
          exact ⟨mem_image_of_mem _ hx₁, mem_image_of_mem _ hx₂⟩
        · intro ⟨⟨y₁, hy₁, he₁⟩, ⟨y₂, hy₂, he₂⟩⟩
          cases x with
          | dup => exact hdup
          | of z =>
            by_cases hz : z = -1
            · subst hz
              exact ⟨hsat K₁ hS₁ hdup.1, hsat K₂ hS₂ hdup.2⟩
            · have hy₁' : y₁ = of z := by
                cases y₁ with
                | dup => exact (hz he₁.symm).elim
                | of w => exact congrArg of he₁
              have hy₂' : y₂ = of z := by
                cases y₂ with
                | dup => exact (hz he₂.symm).elim
                | of w => exact congrArg of he₂
              exact ⟨hy₁' ▸ hy₁, hy₂' ▸ hy₂⟩
      rw [heq]
      exact sierpinskiCircle_isCompact_preimage_retract hC12
    · have hK12 : K₁ ∩ K₂ = of '' (of ⁻¹' K₁ ∩ of ⁻¹' K₂) := by
        ext x
        cases x with
        | dup => simp only [hdup, mem_image, mem_inter_iff, mem_preimage, reduceCtorEq, and_false,
            exists_const]
        | of z => simp only [mem_inter_iff, mem_image, mem_preimage, of_injective.eq_iff,
            exists_eq_right]
      rw [hK12]
      have h1 : IsCompact (of ⁻¹' K₁) := by
        by_cases h1d : dup ∈ K₁
        · have heq : of ⁻¹' K₁ = retract '' K₁ := by
            ext z
            constructor
            · intro hz; exact ⟨of z, hz, rfl⟩
            · rintro ⟨y, hy, rfl⟩
              cases y with
              | dup => exact hsat K₁ hS₁ h1d
              | of w => exact hy
          rw [heq]; exact hC₁
        · have hsub : K₁ ⊆ range of := fun x hx ↦ by
            cases x with
            | dup => exact (h1d hx).elim
            | of z => exact mem_range_self z
          exact isOpenEmbedding_of.isInducing.isCompact_preimage' hK₁ hsub
      have h2 : IsCompact (of ⁻¹' K₂) := by
        by_cases h2d : dup ∈ K₂
        · have heq : of ⁻¹' K₂ = retract '' K₂ := by
            ext z
            constructor
            · intro hz; exact ⟨of z, hz, rfl⟩
            · rintro ⟨y, hy, rfl⟩
              cases y with
              | dup => exact hsat K₂ hS₂ h2d
              | of w => exact hy
          rw [heq]; exact hC₂
        · have hsub : K₂ ⊆ range of := fun x hx ↦ by
            cases x with
            | dup => exact (h2d hx).elim
            | of z => exact mem_range_self z
          exact isOpenEmbedding_of.isInducing.isCompact_preimage' hK₂ hsub
      exact (h1.inter_right h2.isClosed).image continuous_of

/-- The Sierpiński circle is of second category. -/
theorem sierpinskiCircle_secondCategory : ¬IsMeagre (univ : Set SierpinskiCircle) := by
  intro hm
  rw [isMeagre_iff_countable_union_isNowhereDense] at hm
  obtain ⟨S, hSnd, hSc, hcov⟩ := hm
  have hmeagre_circle : IsMeagre (univ : Set Circle) := by
    rw [isMeagre_iff_countable_union_isNowhereDense]
    refine ⟨(fun A ↦ of ⁻¹' A) '' S, ?_, hSc.image _, ?_⟩
    · rintro _ ⟨A, hAS, rfl⟩
      rw [IsNowhereDense, eq_empty_iff_forall_notMem]
      intro z hz
      have hopen : IsOpen (of '' interior (closure (of ⁻¹' A))) :=
        isOpenEmbedding_of.isOpenMap _ isOpen_interior
      have hsub : of '' interior (closure (of ⁻¹' A)) ⊆ closure A := by
        rintro _ ⟨w, hw, rfl⟩
        have hw' : w ∈ closure (of ⁻¹' A) := interior_subset hw
        exact continuous_of.closure_preimage_subset A hw'
      have hmem : of z ∈ interior (closure A) :=
        interior_maximal hsub hopen ⟨z, hz, rfl⟩
      rw [hSnd A hAS] at hmem
      exact hmem
    · intro z _
      obtain ⟨A, hAS, hmem⟩ := mem_sUnion.mp (hcov (mem_univ (of z)))
      exact mem_sUnion.mpr ⟨of ⁻¹' A, ⟨A, hAS, rfl⟩, hmem⟩
  exact not_isMeagre_univ_of_baireSpace hmeagre_circle

/-- The Sierpiński circle is not semiregular. -/
theorem sierpinskiCircle_not_semiregularSpace : ¬SemiregularSpace SierpinskiCircle := by
  intro hsr
  obtain ⟨V, hVreg, hVmem, hVsub⟩ :=
    hsr.isTopologicalBasis.isOpen_iff.mp isOpenEmbedding_of.isOpen_range
      (of (-1)) (mem_range_self (-1))
  have hVopen : IsOpen V := by rw [← hVreg]; exact isOpen_interior
  have hdup_cl : dup ∈ closure V := by
    rw [mem_closure_iff]
    intro W hW hdupW
    exact ⟨of (-1), (SierpinskiCircle.isOpen_iff.mp hW).2 hdupW, hVmem⟩
  have hopen_ins : IsOpen (insert dup V) := by
    rw [SierpinskiCircle.isOpen_iff]
    refine ⟨?_, fun _ ↦ Or.inr hVmem⟩
    have : of ⁻¹' insert dup V = of ⁻¹' V := by
      ext z; simp only [mem_preimage, mem_insert_iff, reduceCtorEq, false_or]
    rw [this]
    exact (SierpinskiCircle.isOpen_iff.mp hVopen).1
  have hsub_cl : insert dup V ⊆ closure V :=
    insert_subset hdup_cl subset_closure
  have hdup_V : dup ∈ V := by
    rw [← hVreg]
    exact interior_maximal hsub_cl hopen_ins (mem_insert dup V)
  obtain ⟨z, hz⟩ := hVsub hdup_V
  exact dup_ne_of z hz.symm

/-- The Sierpiński circle has a countable dispersion set. -/
theorem sierpinskiCircle_hasCountableDispersionSet :
    HasCountableDispersionSet SierpinskiCircle := by
  let Qre : Set Circle := {z : Circle | ∃ q : ℚ, (z : ℂ).re = q}
  let Qim : Set Circle := {z : Circle | ∃ q : ℚ, (z : ℂ).im = q}
  have hQre : Qre.Countable := by
    have hsub : Qre ⊆ ⋃ q : ℚ, {z : Circle | (z : ℂ).re = q} := fun z ⟨q, hq⟩ ↦
      mem_iUnion.mpr ⟨q, hq⟩
    refine (countable_iUnion fun q : ℚ ↦ ?_).mono hsub
    have hfin : ({z : Circle | (z : ℂ).re = q}).Finite := by
      have hcard : ∀ z₁ z₂ z₃ : Circle, (z₁ : ℂ).re = q → (z₂ : ℂ).re = q → (z₃ : ℂ).re = q →
          z₁ = z₂ ∨ z₁ = z₃ ∨ z₂ = z₃ := by
        intro z₁ z₂ z₃ h1 h2 h3
        have him : ∀ z : Circle, (z : ℂ).re = q → (z : ℂ).im ^ 2 = 1 - (q : ℝ) ^ 2 := by
          intro z hz
          have hnorm : (z : ℂ).re ^ 2 + (z : ℂ).im ^ 2 = 1 := by
            have h1 : Complex.normSq (z : ℂ) = 1 := by
              rw [Complex.normSq_eq_norm_sq, Circle.norm_coe, one_pow]
            simpa only [sq, Complex.normSq_apply] using h1
          rw [hz] at hnorm; linarith
        have h12 : (z₁ : ℂ).im = (z₂ : ℂ).im ∨ (z₁ : ℂ).im = -(z₂ : ℂ).im :=
          sq_eq_sq_iff_eq_or_eq_neg.mp ((him z₁ h1).trans (him z₂ h2).symm)
        have h13 : (z₁ : ℂ).im = (z₃ : ℂ).im ∨ (z₁ : ℂ).im = -(z₃ : ℂ).im :=
          sq_eq_sq_iff_eq_or_eq_neg.mp ((him z₁ h1).trans (him z₃ h3).symm)
        rcases h12 with h12 | h12
        · left; exact Subtype.ext (Complex.ext (h1.trans h2.symm) h12)
        · rcases h13 with h13 | h13
          · right; left; exact Subtype.ext (Complex.ext (h1.trans h3.symm) h13)
          · right; right; exact Subtype.ext (Complex.ext (h2.trans h3.symm) (by linarith))
      by_contra hinf
      have hinf' : Set.Infinite {z : Circle | (z : ℂ).re = q} := hinf
      obtain ⟨z₁, hz1⟩ := hinf'.nonempty
      obtain ⟨z₂, hz2, h21⟩ := (hinf'.sdiff (finite_singleton z₁)).nonempty
      obtain ⟨z₃, hz3, h312⟩ := (hinf'.sdiff ((finite_singleton z₁).insert z₂)).nonempty
      rcases hcard z₁ z₂ z₃ hz1 hz2 hz3 with rfl | rfl | rfl
      · exact h21 rfl
      · exact h312 (Or.inr rfl)
      · exact h312 (Or.inl rfl)
    exact hfin.countable
  have hQim : Qim.Countable := by
    have hsub : Qim ⊆ ⋃ q : ℚ, {z : Circle | (z : ℂ).im = q} := fun z ⟨q, hq⟩ ↦
      mem_iUnion.mpr ⟨q, hq⟩
    refine (countable_iUnion fun q : ℚ ↦ ?_).mono hsub
    have hfin : ({z : Circle | (z : ℂ).im = q}).Finite := by
      have hcard : ∀ z₁ z₂ z₃ : Circle, (z₁ : ℂ).im = q → (z₂ : ℂ).im = q → (z₃ : ℂ).im = q →
          z₁ = z₂ ∨ z₁ = z₃ ∨ z₂ = z₃ := by
        intro z₁ z₂ z₃ h1 h2 h3
        have hre : ∀ z : Circle, (z : ℂ).im = q → (z : ℂ).re ^ 2 = 1 - (q : ℝ) ^ 2 := by
          intro z hz
          have hnorm : (z : ℂ).re ^ 2 + (z : ℂ).im ^ 2 = 1 := by
            have h1 : Complex.normSq (z : ℂ) = 1 := by
              rw [Complex.normSq_eq_norm_sq, Circle.norm_coe, one_pow]
            simpa only [sq, Complex.normSq_apply] using h1
          rw [hz] at hnorm; linarith
        have h12 : (z₁ : ℂ).re = (z₂ : ℂ).re ∨ (z₁ : ℂ).re = -(z₂ : ℂ).re :=
          sq_eq_sq_iff_eq_or_eq_neg.mp ((hre z₁ h1).trans (hre z₂ h2).symm)
        have h13 : (z₁ : ℂ).re = (z₃ : ℂ).re ∨ (z₁ : ℂ).re = -(z₃ : ℂ).re :=
          sq_eq_sq_iff_eq_or_eq_neg.mp ((hre z₁ h1).trans (hre z₃ h3).symm)
        rcases h12 with h12 | h12
        · left; exact Subtype.ext (Complex.ext h12 (h1.trans h2.symm))
        · rcases h13 with h13 | h13
          · right; left; exact Subtype.ext (Complex.ext h13 (h1.trans h3.symm))
          · right; right; exact Subtype.ext (Complex.ext (by linarith) (h2.trans h3.symm))
      by_contra hinf
      have hinf' : Set.Infinite {z : Circle | (z : ℂ).im = q} := hinf
      obtain ⟨z₁, hz1⟩ := hinf'.nonempty
      obtain ⟨z₂, hz2, h21⟩ := (hinf'.sdiff (finite_singleton z₁)).nonempty
      obtain ⟨z₃, hz3, h312⟩ := (hinf'.sdiff ((finite_singleton z₁).insert z₂)).nonempty
      rcases hcard z₁ z₂ z₃ hz1 hz2 hz3 with rfl | rfl | rfl
      · exact h21 rfl
      · exact h312 (Or.inr rfl)
      · exact h312 (Or.inl rfl)
    exact hfin.countable
  refine ⟨insert dup (of '' (Qre ∪ Qim)), ((hQre.union hQim).image of).insert dup, ?_⟩
  intro S hSsub hSconn
  have hSrange : S ⊆ range of := by
    intro x hx
    cases x with
    | dup => exact (hSsub hx (Or.inl rfl)).elim
    | of z => exact mem_range_self z
  have hTconn : IsPreconnected (of ⁻¹' S) := by
    have heq : of ⁻¹' S = retract '' S := by
      ext z
      constructor
      · intro hz; exact ⟨of z, hz, rfl⟩
      · rintro ⟨x, hx, rfl⟩
        obtain ⟨w, rfl⟩ := hSrange hx
        exact hx
    rw [heq]
    exact hSconn.image _ continuous_retract.continuousOn
  intro x hx y hy
  obtain ⟨a, rfl⟩ := hSrange hx
  obtain ⟨b, rfl⟩ := hSrange hy
  by_contra hne
  have hab : a ≠ b := fun h ↦ hne (congrArg of h)
  have hre_or_im : (a : ℂ).re ≠ (b : ℂ).re ∨ (a : ℂ).im ≠ (b : ℂ).im := by
    by_contra h; push Not at h
    exact hab (Subtype.ext (Complex.ext h.1 h.2))
  rcases hre_or_im with hre | him
  · have himg : IsPreconnected ((fun z : Circle ↦ (z : ℂ).re) '' (of ⁻¹' S)) :=
      hTconn.image _ (Complex.continuous_re.comp continuous_subtypeVal).continuousOn
    rcases lt_or_gt_of_ne hre with hlt | hgt
    · obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn hlt
      obtain ⟨z, hzS, hzq⟩ := himg.Icc_subset (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
        ⟨hq1.le, hq2.le⟩
      exact hSsub hzS (Or.inr ⟨z, Or.inl ⟨q, hzq⟩, rfl⟩)
    · obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn hgt
      obtain ⟨z, hzS, hzq⟩ := himg.Icc_subset (mem_image_of_mem _ hy) (mem_image_of_mem _ hx)
        ⟨hq1.le, hq2.le⟩
      exact hSsub hzS (Or.inr ⟨z, Or.inl ⟨q, hzq⟩, rfl⟩)
  · have himg : IsPreconnected ((fun z : Circle ↦ (z : ℂ).im) '' (of ⁻¹' S)) :=
      hTconn.image _ (Complex.continuous_im.comp continuous_subtypeVal).continuousOn
    rcases lt_or_gt_of_ne him with hlt | hgt
    · obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn hlt
      obtain ⟨z, hzS, hzq⟩ := himg.Icc_subset (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
        ⟨hq1.le, hq2.le⟩
      exact hSsub hzS (Or.inr ⟨z, Or.inr ⟨q, hzq⟩, rfl⟩)
    · obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn hgt
      obtain ⟨z, hzS, hzq⟩ := himg.Icc_subset (mem_image_of_mem _ hy) (mem_image_of_mem _ hx)
        ⟨hq1.le, hq2.le⟩
      exact hSsub hzS (Or.inr ⟨z, Or.inr ⟨q, hzq⟩, rfl⟩)

end SierpinskiCircle

/-! ### 3. Jia's countable well-filtered non-sober dcpo (`TopologyByExample.JiaDcpo`) -/

section JiaDcpo

open TopologyByExample.JiaDcpo

/-- `JiaDcpo` is not ultraconnected: `closure {top 0 0}` and `closure {top 0 1}` are disjoint. -/
theorem jiaDcpo_not_ultraconnectedSpace : ¬UltraconnectedSpace JiaDcpo := by
  intro hu
  have hc0 : IsClosed (Iic (top 0 0)) := by
    rw [← isOpen_compl_iff]
    refine ⟨fun _ _ hxy hn h ↦ hn (hxy.trans h), fun i j ht ↦ ⟨1, by simpa using ht⟩⟩
  have hc1 : IsClosed (Iic (top 0 1)) := by
    rw [← isOpen_compl_iff]
    refine ⟨fun _ _ hxy hn h ↦ hn (hxy.trans h), fun i j ht ↦ ⟨2, by simpa using ht⟩⟩
  obtain ⟨x, hx0, hx1⟩ := hu.closure_inter_closure_nonempty (top 0 0) (top 0 1)
  have hx0' : x ≤ top 0 0 := closure_minimal (singleton_subset_iff.mpr (mem_Iic.mpr le_rfl)) hc0 hx0
  have hx1' : x ≤ top 0 1 := closure_minimal (singleton_subset_iff.mpr (mem_Iic.mpr le_rfl)) hc1 hx1
  cases x with
  | top a b =>
    simp only [top_le_top] at hx0' hx1'
    omega
  | fin i j k =>
    simp only [fin_le_top] at hx0' hx1'
    omega

/-- `JiaDcpo` is not normal: it is hyperconnected yet has two disjoint nonempty closed sets. -/
theorem jiaDcpo_not_normalSpace : ¬NormalSpace JiaDcpo := by
  intro hn
  have hc0 : IsClosed (Iic (top 0 0)) := by
    rw [← isOpen_compl_iff]
    refine ⟨fun _ _ hxy hn h ↦ hn (hxy.trans h), fun i j ht ↦ ⟨1, by simpa using ht⟩⟩
  have hc1 : IsClosed (Iic (top 0 1)) := by
    rw [← isOpen_compl_iff]
    refine ⟨fun _ _ hxy hn h ↦ hn (hxy.trans h), fun i j ht ↦ ⟨2, by simpa using ht⟩⟩
  have hdisj : Disjoint (Iic (top 0 0)) (Iic (top 0 1)) := by
    rw [disjoint_left]
    intro x hx0 hx1
    cases x with
    | top a b => simp only [mem_Iic, top_le_top] at hx0 hx1; omega
    | fin i j k => simp only [mem_Iic, fin_le_top] at hx0 hx1; omega
  obtain ⟨U, V, hUo, hVo, h0U, h1V, hUV⟩ := normal_separation hc0 hc1 hdisj
  obtain ⟨z, _, hzU, hzV⟩ :=
    PreirreducibleSpace.isPreirreducible_univ U V hUo hVo
      ⟨top 0 0, mem_univ _, h0U (mem_Iic.mpr le_rfl)⟩
      ⟨top 0 1, mem_univ _, h1V (mem_Iic.mpr le_rfl)⟩
  exact Set.disjoint_left.mp hUV hzU hzV

/-- Every nonempty open set in `JiaDcpo` contains `top (x.block + n) b` for arbitrarily large
blocks and columns. -/
private theorem jiaDcpo_open_reaches_block {U : Set JiaDcpo} (hU : IsOpen U) {x : JiaDcpo}
    (hx : x ∈ U) : ∀ m : ℕ, x.block < m → ∃ k : ℕ, ∀ b ≥ k, top m b ∈ U := by
  intro m hm
  have hstep : ∀ i j : ℕ, top i j ∈ U → ∃ k : ℕ, ∀ b ≥ k, top (i + 1) b ∈ U := by
    intro i j hij
    obtain ⟨k, hk⟩ := hU.2 i j hij
    exact ⟨k, fun b hb ↦ hU.1 (fin_le_top.mpr (Or.inr ⟨rfl, hb⟩)) hk⟩
  have htopx : top x.block x.column ∈ U := by
    cases x with
    | fin i j k => exact hU.1 (fin_le_top.mpr (Or.inl ⟨rfl, rfl⟩)) hx
    | top i j => exact hx
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_lt hm
  induction d with
  | zero => exact hstep x.block x.column htopx
  | succ d ih =>
    obtain ⟨k, hk⟩ := ih (by omega)
    exact hstep (x.block + d + 1) k (hk k le_rfl)

/-- `JiaDcpo` is not weakly locally compact: every compact set has bounded blocks, while every
nonempty open set has unbounded blocks. -/
theorem jiaDcpo_not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace JiaDcpo := by
  intro h
  obtain ⟨K, hKc, hKnhds⟩ := h.exists_compact_mem_nhds (top 0 0)
  obtain ⟨U, hUK, hUo, h0U⟩ := mem_nhds_iff.mp hKnhds
  obtain ⟨M, hM⟩ := JiaDcpo.bounded_blocks hKc
  obtain ⟨k, hk⟩ := jiaDcpo_open_reaches_block hUo h0U (M + 1) (by simp [block])
  have hle : M + 1 ≤ M := hM ⟨top (M + 1) k, hUK (hk k le_rfl), rfl⟩
  omega

/-- `JiaDcpo` is not limit-point compact: `{fin 0 j 0 | j : ℕ}` has no accumulation point. -/
theorem jiaDcpo_not_limitPointCompact :
    ¬(∀ s : Set JiaDcpo, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  intro h
  let S : Set JiaDcpo := range (fun j : ℕ ↦ fin 0 j 0)
  have hSinf : S.Infinite := infinite_range_of_injective fun a b hab ↦ by
    cases hab; rfl
  obtain ⟨x, hx⟩ := h S hSinf
  rw [accPt_iff_nhds] at hx
  by_cases hb : x.block = 0
  · let U : Set JiaDcpo :=
      {y | 1 ≤ y.block ∨ (y.block = 0 ∧ y.column = x.column ∧ y ≠ fin 0 x.column 0)}
    have hUo : IsOpen U := by
      refine ⟨?_, ?_⟩
      · intro a b hab ha
        rcases ha with ha1 | ⟨ha0, hac, hane⟩
        · left
          cases a <;> cases b <;> simp only [block, fin_le_fin, fin_le_top, top_le_top,
            not_top_le_fin] at ha1 hab ⊢ <;> omega
        · cases a with
          | top i j =>
            cases b with
            | fin a' b' c' => exact (not_top_le_fin hab).elim
            | top a' b' =>
              simp only [top_le_top] at hab
              rcases hab with ⟨rfl, rfl⟩
              exact Or.inr ⟨ha0, hac, hane⟩
          | fin i j k =>
            cases b with
            | fin a' b' c' =>
              simp only [fin_le_fin] at hab
              rcases hab with ⟨rfl, rfl, hkc⟩
              refine Or.inr ⟨ha0, hac, fun heq ↦ ?_⟩
              cases heq
              simp only [block, column] at ha0 hac
              have hk0 : k = 0 := by omega
              subst hk0
              exact hane (by cases ha0; cases hac; rfl)
            | top a' b' =>
              simp only [fin_le_top] at hab
              rcases hab with ⟨rfl, rfl⟩ | ⟨hinc, _⟩
              · exact Or.inr ⟨ha0, hac, by simp only [ne_eq, reduceCtorEq, not_false_eq_true]⟩
              · left; simp only [block]; omega
      · intro i j hij
        rcases hij with h1 | ⟨h0, hc, _⟩
        · exact ⟨0, Or.inl h1⟩
        · exact ⟨1, Or.inr ⟨h0, hc, by simp⟩⟩
    by_cases hxeq : x = fin 0 x.column 0
    · let V : Set JiaDcpo := insert x U
      have hVo : IsOpen V := by
        refine ⟨?_, ?_⟩
        · rintro a b hab (rfl | haU)
          · by_cases hba : b = a
            · exact Or.inl hba
            · right
              rw [hxeq] at hab hba
              cases b with
              | fin a' b' c' =>
                simp only [fin_le_fin] at hab
                rcases hab with ⟨rfl, rfl, _⟩
                exact Or.inr ⟨rfl, rfl, hba⟩
              | top a' b' =>
                simp only [fin_le_top] at hab
                rcases hab with ⟨rfl, rfl⟩ | ⟨hinc, _⟩
                · exact Or.inr ⟨rfl, rfl, by simp only [ne_eq, reduceCtorEq, not_false_eq_true]⟩
                · left; simp only [block]; omega
          · exact Or.inr (hUo.1 hab haU)
        · rintro i j (hEq | hij)
          · rw [hxeq] at hEq; cases hEq
          · obtain ⟨k, hk⟩ := hUo.2 i j hij
            exact ⟨k, Or.inr hk⟩
      obtain ⟨y, ⟨hyV, ⟨j, rfl⟩⟩, hyne⟩ := hx V (hVo.mem_nhds (Or.inl rfl))
      rcases hyV with rfl | hyU
      · exact hyne rfl
      · rcases hyU with h1 | ⟨_, hc, hne⟩
        · simp only [block, nonpos_iff_eq_zero, one_ne_zero] at h1
        · simp only [column] at hc
          exact hne (by cases hc; rfl)
    · have hxU : x ∈ U := Or.inr ⟨hb, rfl, hxeq⟩
      obtain ⟨y, ⟨hyU, ⟨j, rfl⟩⟩, _⟩ := hx U (hUo.mem_nhds hxU)
      rcases hyU with h1 | ⟨_, hc, hne⟩
      · simp only [block, nonpos_iff_eq_zero, one_ne_zero] at h1
      · simp only [column] at hc
        exact hne (by cases hc; rfl)
  · let U : Set JiaDcpo := {y | 1 ≤ y.block}
    have hUo : IsOpen U := by
      refine ⟨fun a b hab ha ↦ ?_, fun i j hij ↦ ⟨0, hij⟩⟩
      cases a <;> cases b <;> simp only [U, Set.mem_ofPred_eq, block, fin_le_fin, fin_le_top,
        top_le_top, not_top_le_fin] at ha hab ⊢ <;> omega
    have hxU : x ∈ U := by change 1 ≤ x.block; omega
    obtain ⟨y, ⟨hyU, ⟨j, rfl⟩⟩, _⟩ := hx U (hUo.mem_nhds hxU)
    simp only [block, mem_ofPred_eq, nonpos_iff_eq_zero, one_ne_zero, U] at hyU

/-- `JiaDcpo` is not countably metacompact. -/
theorem jiaDcpo_not_countablyMetacompactSpace : ¬CountablyMetacompactSpace JiaDcpo := by
  intro hcm
  let U : ℕ → Set JiaDcpo := fun n ↦ {y | 1 ≤ y.block ∨ y.column ≤ n}
  have hUo : ∀ n, IsOpen (U n) := by
    intro n
    refine ⟨fun a b hab ha ↦ ?_, fun i j hij ↦ ⟨0, hij⟩⟩
    cases a <;> cases b <;> simp only [U, Set.mem_ofPred_eq, block, column, fin_le_fin, fin_le_top,
      top_le_top, not_top_le_fin] at ha hab ⊢ <;> omega
  have hcov : ⋃₀ range U = univ := by
    ext y; simp only [mem_sUnion, mem_range, exists_exists_eq_and, mem_univ, iff_true]
    exact ⟨y.column, Or.inr le_rfl⟩
  obtain ⟨V, hVo, hVcov, hVpf, hVref⟩ :=
    hcm.pointFinite_refinement (range U) (countable_range U)
      (by rintro _ ⟨n, rfl⟩; exact hUo n) hcov
  have htop_mem : ∀ m : ℕ, ∃ v ∈ V, fin 0 m 0 ∈ v ∧ top 1 0 ∈ v := by
    intro m
    obtain ⟨v, hvV, hmv⟩ := mem_sUnion.mp (hVcov ▸ mem_univ (fin 0 m 0))
    exact ⟨v, hvV, hmv, (hVo v hvV).1 (fin_le_top.mpr (Or.inr ⟨rfl, Nat.zero_le 0⟩)) hmv⟩
  have hfin := hVpf (top 1 0)
  have hbdd : ∃ M : ℕ, ∀ v : V, top 1 0 ∈ (v : Set JiaDcpo) →
      ∀ m : ℕ, fin 0 m 0 ∈ (v : Set JiaDcpo) → m ≤ M := by
    have hchoose : ∀ v : V, ∃ n : ℕ, (v : Set JiaDcpo) ⊆ U n := fun v ↦ by
      obtain ⟨_, ⟨n, rfl⟩, hsub⟩ := hVref v.val v.property
      exact ⟨n, hsub⟩
    choose n hn using hchoose
    have hfin' : ({v : V | top 1 0 ∈ (v : Set JiaDcpo)}).Finite := hfin
    obtain ⟨M, hM⟩ := (hfin'.image n).bddAbove
    refine ⟨M, fun v hv m hm ↦ ?_⟩
    have hmU : fin 0 m 0 ∈ U (n v) := hn v hm
    have hleM : n v ≤ M := hM ⟨v, hv, rfl⟩
    simp only [U, Set.mem_ofPred_eq, block, column] at hmU
    omega
  obtain ⟨M, hM⟩ := hbdd
  obtain ⟨v, hvV, hmv, htopv⟩ := htop_mem (M + 1)
  have := hM ⟨v, hvV⟩ htopv (M + 1) hmv
  omega

/-- `JiaDcpo` is locally path connected: every open set is path connected. -/
theorem jiaDcpo_locallyPathConnectedSpace : LocallyPathConnectedSpace JiaDcpo := by
  have hwalk : ∀ {U : Set JiaDcpo}, IsOpen U → ∀ x ∈ U, ∀ m : ℕ, x.block < m →
      ∃ k : ℕ, ∀ b ≥ k, JoinedIn U x (top m b) := by
    intro U hU x hx m hm
    have hstep : ∀ i j : ℕ, top i j ∈ U →
        ∃ k : ℕ, ∀ b ≥ k, JoinedIn U (top i j) (top (i + 1) b) := by
      intro i j hij
      obtain ⟨k, hk⟩ := hU.2 i j hij
      refine ⟨k, fun b hb ↦ ?_⟩
      have h1 : JoinedIn U (fin i j k) (top i j) :=
        joinedIn_of_specLE hk hij (spec_iff.mpr (fin_le_top.mpr (Or.inl ⟨rfl, rfl⟩)))
      have h2 : JoinedIn U (fin i j k) (top (i + 1) b) :=
        joinedIn_of_specLE hk (hU.1 (fin_le_top.mpr (Or.inr ⟨rfl, hb⟩)) hk)
          (spec_iff.mpr (fin_le_top.mpr (Or.inr ⟨rfl, hb⟩)))
      exact h1.symm.trans h2
    have htopx : top x.block x.column ∈ U := by
      cases x with
      | fin i j k => exact hU.1 (fin_le_top.mpr (Or.inl ⟨rfl, rfl⟩)) hx
      | top i j => exact hx
    have hjx : JoinedIn U x (top x.block x.column) :=
      joinedIn_of_specLE hx htopx (spec_iff.mpr (by cases x <;> simp [block, column]))
    obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_lt hm
    induction d with
    | zero =>
      obtain ⟨k, hk⟩ := hstep x.block x.column htopx
      exact ⟨k, fun b hb ↦ hjx.trans (hk b hb)⟩
    | succ d ih =>
      obtain ⟨k₁, hk₁⟩ := ih (by omega)
      have htop1 : top (x.block + d + 1) k₁ ∈ U := (hk₁ k₁ le_rfl).target_mem
      obtain ⟨k₂, hk₂⟩ := hstep (x.block + d + 1) k₁ htop1
      exact ⟨k₂, fun b hb ↦ (hk₁ k₁ le_rfl).trans (hk₂ b hb)⟩
  constructor
  intro x
  rw [hasBasis_self]
  intro O hO
  obtain ⟨U, hUO, hUo, hxU⟩ := mem_nhds_iff.mp hO
  refine ⟨U, hUo.mem_nhds hxU, ?_, hUO⟩
  refine ⟨x, hxU, fun y hy ↦ ?_⟩
  let m := max x.block y.block + 1
  obtain ⟨k₁, hk₁⟩ := hwalk hUo x hxU m (by omega)
  obtain ⟨k₂, hk₂⟩ := hwalk hUo y hy m (by omega)
  exact (hk₁ (max k₁ k₂) (le_max_left _ _)).trans (hk₂ (max k₁ k₂) (le_max_right _ _)).symm

/-- `JiaDcpo` is not biconnected. -/
theorem jiaDcpo_not_biconnectedSpace : ¬BiconnectedSpace JiaDcpo := by
  let S : Set JiaDcpo := {x | Even x.column}
  refine not_biconnectedSpace_of_two_dense S ?_ ?_ ?_ ?_
  · intro U hU ⟨x, hx⟩
    obtain ⟨k, hk⟩ := jiaDcpo_open_reaches_block hU hx (x.block + 1) (Nat.lt_succ_self _)
    exact ⟨top (x.block + 1) (2 * k), hk (2 * k) (by omega), ⟨k, by simp only [column]; omega⟩⟩
  · intro U hU ⟨x, hx⟩
    obtain ⟨k, hk⟩ := jiaDcpo_open_reaches_block hU hx (x.block + 1) (Nat.lt_succ_self _)
    refine ⟨top (x.block + 1) (2 * k + 1), hk (2 * k + 1) (by omega), ?_⟩
    simp only [mem_compl_iff, S, Set.mem_ofPred_eq, column]
    rintro ⟨r, hr⟩; omega
  · intro hsub
    have := hsub (show top 0 0 ∈ S from ⟨0, rfl⟩) (show top 0 2 ∈ S from ⟨1, rfl⟩)
    cases this
  · intro hsub
    have h1 : top 0 1 ∈ Sᶜ := by rintro ⟨r, hr⟩; simp only [column] at hr; omega
    have h3 : top 0 3 ∈ Sᶜ := by rintro ⟨r, hr⟩; simp only [column] at hr; omega
    have := hsub h1 h3
    cases this

/-- `JiaDcpo` is not Fréchet–Urysohn. -/
theorem jiaDcpo_not_frechetUrysohnSpace : ¬FrechetUrysohnSpace JiaDcpo := by
  intro hfu
  let S : Set JiaDcpo := {x | ∃ j k, x = fin 1 j k}
  have hmem : top 0 0 ∈ closure S := by
    rw [mem_closure_iff]
    intro U hUo h0U
    obtain ⟨k₀, hk₀⟩ := hUo.2 0 0 h0U
    have htop1 : top 1 k₀ ∈ U := hUo.1 (fin_le_top.mpr (Or.inr ⟨rfl, le_rfl⟩)) hk₀
    obtain ⟨k₁, hk₁⟩ := hUo.2 1 k₀ htop1
    exact ⟨fin 1 k₀ k₁, hk₁, k₀, k₁, rfl⟩
  obtain ⟨u, huS, hut⟩ := hfu.closure_subset_seqClosure S hmem
  choose j k hjk using huS
  by_cases hbdd : BddAbove (range j)
  · obtain ⟨J, hJ⟩ := hbdd
    let U : Set JiaDcpo :=
      {y | 2 ≤ y.block ∨ (y.block = 1 ∧ J < y.column) ∨
        (y.block = 0 ∧ y.column = 0 ∧ (y = top 0 0 ∨ ∃ c, J < c ∧ y = fin 0 0 c))}
    have hUo : IsOpen U := by
      refine ⟨?_, ?_⟩
      · intro a b hab ha
        rcases ha with ha2 | ⟨ha1, haJ⟩ | ⟨ha0, hac0, hatop | ⟨c, hcJ, rfl⟩⟩
        · left
          cases a <;> cases b <;> simp only [block, fin_le_fin, fin_le_top, top_le_top,
            not_top_le_fin] at ha2 hab ⊢ <;> omega
        · cases a with
          | fin i' j' k' =>
            cases b with
            | fin a' b' c' =>
              simp only [fin_le_fin] at hab
              rcases hab with ⟨rfl, rfl, _⟩
              exact Or.inr (Or.inl ⟨ha1, haJ⟩)
            | top a' b' =>
              simp only [fin_le_top] at hab
              rcases hab with ⟨rfl, rfl⟩ | ⟨hinc, _⟩
              · exact Or.inr (Or.inl ⟨ha1, haJ⟩)
              · left; simp only [block] at ha1 ⊢; omega
          | top i' j' =>
            cases b with
            | fin _ _ _ => exact (not_top_le_fin hab).elim
            | top a' b' =>
              simp only [top_le_top] at hab
              rcases hab with ⟨rfl, rfl⟩
              exact Or.inr (Or.inl ⟨ha1, haJ⟩)
        · subst hatop
          cases b with
          | fin _ _ _ => exact (not_top_le_fin hab).elim
          | top a' b' =>
            simp only [top_le_top] at hab
            rcases hab with ⟨rfl, rfl⟩
            exact Or.inr (Or.inr ⟨rfl, rfl, Or.inl rfl⟩)
        · cases b with
          | fin a' b' c' =>
            simp only [fin_le_fin] at hab
            rcases hab with ⟨rfl, rfl, hcc⟩
            exact Or.inr (Or.inr ⟨rfl, rfl, Or.inr ⟨c', by omega, rfl⟩⟩)
          | top a' b' =>
            simp only [fin_le_top] at hab
            rcases hab with ⟨rfl, rfl⟩ | ⟨hinc, hcb⟩
            · exact Or.inr (Or.inr ⟨rfl, rfl, Or.inl rfl⟩)
            · exact Or.inr (Or.inl ⟨by simp only [block]; omega, by simp only [column]; omega⟩)
      · intro a b hab
        rcases hab with h2 | ⟨h1, hJ'⟩ | ⟨h0, hc0, _⟩
        · exact ⟨0, Or.inl h2⟩
        · exact ⟨0, Or.inr (Or.inl ⟨h1, hJ'⟩)⟩
        · simp only [block, column] at h0 hc0; subst h0; subst hc0
          exact ⟨J + 1, Or.inr (Or.inr ⟨rfl, rfl, Or.inr ⟨J + 1, Nat.lt_succ_self J, rfl⟩⟩)⟩
    obtain ⟨n, hn⟩ := (hut.eventually (hUo.mem_nhds
      (Or.inr (Or.inr ⟨rfl, rfl, Or.inl rfl⟩)))).exists
    rw [hjk n] at hn
    rcases hn with h2 | ⟨_, hJ'⟩ | ⟨h0, _, _⟩
    · simp only [block, Nat.not_ofNat_le_one] at h2
    · have := hJ (mem_range_self n)
      simp only [column] at hJ'; omega
    · simp only [block, one_ne_zero] at h0
  · -- Unbounded `j`: extract a strictly increasing subsequence and diagonalize `k`.
    have hinf_j : ∀ B : ℕ, ∃ n, B < j n := by
      intro B
      by_contra! hle
      exact hbdd ⟨B, by rintro _ ⟨n, rfl⟩; exact hle n⟩
    have hbuild_step : ∀ prev : ℕ, ∃ n, prev < n ∧ j prev < j n := by
      intro prev
      let B := max (j prev) ((Finset.range (prev + 1)).sup j)
      obtain ⟨n, hn⟩ := hinf_j B
      refine ⟨n, ?_, lt_of_le_of_lt (le_max_left _ _) hn⟩
      by_contra hle
      push Not at hle
      have hleB : j n ≤ B :=
        le_trans (Finset.le_sup (f := j) (Finset.mem_range.mpr (by omega))) (le_max_right _ _)
      omega
    let build : ℕ → ℕ := Nat.rec 0 fun _ prev ↦ Classical.choose (hbuild_step prev)
    have hbuild_spec : ∀ m, build m < build (m + 1) ∧ j (build m) < j (build (m + 1)) :=
      fun m ↦ Classical.choose_spec (hbuild_step (build m))
    have hbuild_strict : StrictMono build := strictMono_nat_of_lt_succ fun m ↦ (hbuild_spec m).1
    have hj_strict : StrictMono (j ∘ build) := strictMono_nat_of_lt_succ fun m ↦ (hbuild_spec m).2
    classical
    let M : ℕ → ℕ := fun b ↦
      if h : ∃ m, j (build m) = b then k (build (Classical.choose h)) + 1 else 0
    let U : Set JiaDcpo :=
      {y | 2 ≤ y.block ∨ (y.block = 1 ∧ (y = top 1 y.column ∨
        ∃ c, M y.column ≤ c ∧ y = fin 1 y.column c)) ∨ (y.block = 0 ∧ y.column = 0)}
    have hUo : IsOpen U := by
      refine ⟨?_, ?_⟩
      · intro a b hab ha
        rcases ha with ha2 | ⟨ha1, hatop | ⟨c, hcM, hfin⟩⟩ | ⟨ha0, hac0⟩
        · left
          cases a <;> cases b <;> simp only [block, fin_le_fin, fin_le_top, top_le_top,
            not_top_le_fin] at ha2 hab ⊢ <;> omega
        · rw [hatop] at hab
          cases b with
          | fin _ _ _ => exact (not_top_le_fin hab).elim
          | top a' b' =>
            simp only [top_le_top] at hab
            rcases hab with ⟨rfl, rfl⟩
            exact Or.inr (Or.inl ⟨rfl, Or.inl rfl⟩)
        · rw [hfin] at hab
          cases b with
          | fin a' b' c' =>
            simp only [fin_le_fin] at hab
            rcases hab with ⟨rfl, rfl, hcc⟩
            exact Or.inr (Or.inl ⟨rfl, Or.inr ⟨c', le_trans hcM hcc, rfl⟩⟩)
          | top a' b' =>
            simp only [fin_le_top] at hab
            rcases hab with ⟨rfl, rfl⟩ | ⟨hinc, _⟩
            · exact Or.inr (Or.inl ⟨rfl, Or.inl rfl⟩)
            · left; simp only [block]; omega
        · cases a with
          | fin i' j' k' =>
            cases b with
            | fin a' b' c' =>
              simp only [fin_le_fin] at hab
              rcases hab with ⟨rfl, rfl, _⟩
              exact Or.inr (Or.inr ⟨ha0, hac0⟩)
            | top a' b' =>
              simp only [fin_le_top] at hab
              rcases hab with ⟨rfl, rfl⟩ | ⟨hinc, _⟩
              · exact Or.inr (Or.inr ⟨ha0, hac0⟩)
              · simp only [block] at ha0
                exact Or.inr (Or.inl ⟨by simp only [block]; omega, Or.inl (by congr 1; omega)⟩)
          | top i' j' =>
            cases b with
            | fin _ _ _ => exact (not_top_le_fin hab).elim
            | top a' b' =>
              simp only [top_le_top] at hab
              rcases hab with ⟨rfl, rfl⟩
              exact Or.inr (Or.inr ⟨ha0, hac0⟩)
      · intro a b hab
        rcases hab with h2 | ⟨h1, _⟩ | ⟨h0, hc0⟩
        · exact ⟨0, Or.inl h2⟩
        · simp only [block] at h1; subst h1
          exact ⟨M b, Or.inr (Or.inl ⟨rfl, Or.inr ⟨M b, le_rfl, rfl⟩⟩)⟩
        · simp only [block, column] at h0 hc0; subst h0; subst hc0
          exact ⟨0, Or.inr (Or.inr ⟨rfl, rfl⟩)⟩
    obtain ⟨N, hN⟩ := eventually_atTop.mp (hut.eventually (hUo.mem_nhds
      (Or.inr (Or.inr ⟨rfl, rfl⟩))))
    have hmemU := hN (build N) (hbuild_strict.id_le N)
    rw [hjk (build N)] at hmemU
    rcases hmemU with h2 | ⟨_, htop | ⟨c, hcM, hfin⟩⟩ | ⟨h0, _⟩
    · simp only [block, Nat.not_ofNat_le_one] at h2
    · cases htop
    · cases hfin
      have hex : ∃ m, j (build m) = j (build N) := ⟨N, rfl⟩
      have hch : Classical.choose hex = N :=
        hj_strict.injective (Classical.choose_spec hex)
      have hMeq : M (j (build N)) = k (build N) + 1 := by
        simp only [M, hex, ↓reduceDIte, hch]
      simp only [column] at hcM
      omega
    · simp only [block, one_ne_zero] at h0

end JiaDcpo

/-! ### 4. Sparse gap grid (`TopologyByExample.Spaces.SparseGapGrid.X`) -/

section SparseGapGrid

open TopologyByExample.Spaces
open TopologyByExample.Spaces.SparseGapGrid

private theorem gapGrid_le_iff {x y : GapGrid.X} :
    x ≤ y ↔ x.i ≤ y.i ∧ (x.j = y.j ∨ x.j + 2 ≤ y.j) := Iff.rfl

private theorem sparseGapGrid_t_ge (n : ℕ) : (n : ℤ) + 2 ≤ SparseGapGrid.t n := by
  induction n with
  | zero => simp only [CharP.cast_eq_zero, zero_add, t, Std.le_refl]
  | succ n ih => rw [SparseGapGrid.t]; omega

private theorem sparseGapGrid_t_strictMono : StrictMono SparseGapGrid.t :=
  strictMono_nat_of_lt_succ fun n ↦ by rw [SparseGapGrid.t]; omega

private theorem sparseGapGrid_tendsto_horiz {x y : SparseGapGrid.X} (h : x.val ≤ y.val) :
    Tendsto (fun n : ℕ ↦ SparseGapGrid.shift y n 0) atTop (𝓝 x) := by
  rw [tendsto_nhds]
  intro U hU hxU
  filter_upwards [hU x hxU y h] with n hn
  exact hn.1

private theorem sparseGapGrid_tendsto_vert {x y : SparseGapGrid.X} (h : x.val ≤ y.val) :
    Tendsto (fun n : ℕ ↦ SparseGapGrid.shift y 0 n) atTop (𝓝 x) := by
  rw [tendsto_nhds]
  intro U hU hxU
  filter_upwards [hU x hxU y h] with n hn
  exact hn.2.1

private theorem sparseGapGrid_tendsto_diag {x y : SparseGapGrid.X} (h : x.val ≤ y.val) :
    Tendsto (fun n : ℕ ↦ SparseGapGrid.shift y (SparseGapGrid.t n) (SparseGapGrid.t n))
      atTop (𝓝 x) := by
  rw [tendsto_nhds]
  intro U hU hxU
  filter_upwards [hU x hxU y h] with n hn
  exact hn.2.2

/-- `SparseGapGrid.X` does not have unique sequential limits. -/
theorem sparseGapGrid_not_uniqueSequentialLimitsSpace :
    ¬UniqueSequentialLimitsSpace SparseGapGrid.X := by
  intro h
  let x : SparseGapGrid.X := ⟨⟨0, 0⟩⟩
  let y : SparseGapGrid.X := ⟨⟨0, 2⟩⟩
  have hxy : x.val ≤ y.val := by rw [gapGrid_le_iff]; exact ⟨le_rfl, Or.inr (by decide)⟩
  have heq := h.eq_of_tendsto (sparseGapGrid_tendsto_horiz hxy) (sparseGapGrid_tendsto_horiz le_rfl)
  have : (0 : ℤ) = 2 := congrArg (fun p : SparseGapGrid.X ↦ p.val.j) heq
  omega

/-- `SparseGapGrid.X` is not anticompact: a convergent sequence with its limit is an infinite
compact set. -/
theorem sparseGapGrid_not_anticompactSpace : ¬AnticompactSpace SparseGapGrid.X := by
  intro h
  let x : SparseGapGrid.X := ⟨⟨0, 0⟩⟩
  let u : ℕ → SparseGapGrid.X := fun n ↦ SparseGapGrid.shift x n 0
  have hu : Tendsto u atTop (𝓝 x) := sparseGapGrid_tendsto_horiz le_rfl
  have hc : IsCompact (insert x (range u)) := hu.isCompact_insert_range
  have hfin := h.finite_of_isCompact _ hc
  have hinf : (insert x (range u)).Infinite :=
    (infinite_range_of_injective fun a b hab ↦ by
      have : (a : ℤ) = b := by
        have := congrArg (fun p : SparseGapGrid.X ↦ p.val.i) hab
        simpa only [Nat.cast_inj, shift, zero_add, add_zero, u, x] using this
      omega).mono (subset_insert _ _)
  exact hinf hfin

/-- `SparseGapGrid.X` is Fréchet–Urysohn. -/
theorem sparseGapGrid_frechetUrysohnSpace : FrechetUrysohnSpace SparseGapGrid.X where
  closure_subset_seqClosure S x hx := by
    by_cases hxS : x ∈ S
    · exact ⟨fun _ ↦ x, fun _ ↦ hxS, tendsto_const_nhds⟩
    · by_contra hno
      have hno' : ∀ u : ℕ → SparseGapGrid.X, (∀ n, u n ∈ S) → ¬Tendsto u atTop (𝓝 x) :=
        fun u hu ht ↦ hno ⟨u, hu, ht⟩
      let U : Set SparseGapGrid.X := insert x ({w | x.val ≤ w.val} \ S)
      have hUo : IsOpen U := by
        intro z hz y hzy
        have hxy : x.val ≤ y.val := by
          rcases hz with rfl | ⟨hxz, _⟩
          · exact hzy
          · exact hxz.trans hzy
        have hnot_freq : ∀ u : ℕ → SparseGapGrid.X, Tendsto u atTop (𝓝 x) →
            ∀ᶠ n in atTop, u n ∉ S := by
          intro u hu
          by_contra h
          rw [Filter.not_eventually] at h
          obtain ⟨e, he_strict, he_mem⟩ := Filter.extraction_of_frequently_atTop h
          exact hno' (u ∘ e) (fun n ↦ not_not.mp (he_mem n)) (hu.comp he_strict.tendsto_atTop)
        have ht1 := hnot_freq _ (sparseGapGrid_tendsto_horiz hxy)
        have ht2 := hnot_freq _ (sparseGapGrid_tendsto_vert hxy)
        have ht3 := hnot_freq _ (sparseGapGrid_tendsto_diag hxy)
        filter_upwards [eventually_ge_atTop 2, ht1, ht2, ht3] with n hn h1 h2 h3
        have htn := sparseGapGrid_t_ge n
        have hle1 : x.val ≤ (SparseGapGrid.shift y n 0).val :=
          hxy.trans (by rw [gapGrid_le_iff]; simp [SparseGapGrid.shift])
        have hle2 : x.val ≤ (SparseGapGrid.shift y 0 n).val :=
          hxy.trans (by rw [gapGrid_le_iff]; simp [SparseGapGrid.shift]; omega)
        have hle3 : x.val ≤ (SparseGapGrid.shift y (SparseGapGrid.t n) (SparseGapGrid.t n)).val :=
          hxy.trans (by rw [gapGrid_le_iff]; simp [SparseGapGrid.shift]; omega)
        exact ⟨Or.inr ⟨hle1, h1⟩, Or.inr ⟨hle2, h2⟩, Or.inr ⟨hle3, h3⟩⟩
      obtain ⟨w, hwU, hwS⟩ := mem_closure_iff.mp hx U hUo (mem_insert x _)
      rcases hwU with rfl | ⟨_, hwnS⟩
      · exact hxS hwS
      · exact hwnS hwS

/-- A diagonal set `{(m + 2, k m)}` with `k m` growing fast enough is closed and discrete in
`SparseGapGrid.X`. -/
private theorem sparseGapGrid_fast_set_tails (k : ℕ → ℕ)
    (hk_inc : StrictMono k)
    (hk_gap : StrictMono fun m ↦ (k m : ℤ) - ((m : ℤ) + 2)) :
    ∀ y : SparseGapGrid.X,
      SparseGapGrid.Tails ({p : SparseGapGrid.X | ∃ m : ℕ, p = ⟨⟨(m : ℤ) + 2, (k m : ℤ)⟩⟩}ᶜ) y := by
  intro y
  let D : Set SparseGapGrid.X := {p | ∃ m : ℕ, p = ⟨⟨(m : ℤ) + 2, (k m : ℤ)⟩⟩}
  have h1 : ∀ᶠ n : ℕ in atTop, SparseGapGrid.shift y n 0 ∉ D := by
    have hfin : {n : ℕ | SparseGapGrid.shift y n 0 ∈ D}.Finite := by
      refine Set.Subsingleton.finite fun n₁ hn₁ n₂ hn₂ ↦ ?_
      obtain ⟨m₁, hm₁⟩ := hn₁
      obtain ⟨m₂, hm₂⟩ := hn₂
      have hj1 : y.val.j = k m₁ := by
        have := congrArg (fun p : SparseGapGrid.X ↦ p.val.j) hm₁
        simpa only [shift, add_zero] using this
      have hj2 : y.val.j = k m₂ := by
        have := congrArg (fun p : SparseGapGrid.X ↦ p.val.j) hm₂
        simpa only [shift, add_zero] using this
      have hm : m₁ = m₂ := hk_inc.injective (by omega)
      subst hm
      have hi1 := congrArg (fun p : SparseGapGrid.X ↦ p.val.i) hm₁
      have hi2 := congrArg (fun p : SparseGapGrid.X ↦ p.val.i) hm₂
      simp only [SparseGapGrid.shift] at hi1 hi2
      omega
    obtain ⟨B, hB⟩ := hfin.bddAbove
    exact eventually_atTop.mpr ⟨B + 1, fun n hn hmem ↦ absurd (hB hmem) (by omega)⟩
  have h2 : ∀ᶠ n : ℕ in atTop, SparseGapGrid.shift y 0 n ∉ D := by
    have hfin : {n : ℕ | SparseGapGrid.shift y 0 n ∈ D}.Finite := by
      refine Set.Subsingleton.finite fun n₁ hn₁ n₂ hn₂ ↦ ?_
      obtain ⟨m₁, hm₁⟩ := hn₁
      obtain ⟨m₂, hm₂⟩ := hn₂
      have hi1 := congrArg (fun p : SparseGapGrid.X ↦ p.val.i) hm₁
      have hi2 := congrArg (fun p : SparseGapGrid.X ↦ p.val.i) hm₂
      simp only [SparseGapGrid.shift] at hi1 hi2
      have hm : m₁ = m₂ := by omega
      subst hm
      have hj1 := congrArg (fun p : SparseGapGrid.X ↦ p.val.j) hm₁
      have hj2 := congrArg (fun p : SparseGapGrid.X ↦ p.val.j) hm₂
      simp only [SparseGapGrid.shift] at hj1 hj2
      omega
    obtain ⟨B, hB⟩ := hfin.bddAbove
    exact eventually_atTop.mpr ⟨B + 1, fun n hn hmem ↦ absurd (hB hmem) (by omega)⟩
  have h3 : ∀ᶠ n : ℕ in atTop,
      SparseGapGrid.shift y (SparseGapGrid.t n) (SparseGapGrid.t n) ∉ D := by
    have hfin : {n : ℕ |
        SparseGapGrid.shift y (SparseGapGrid.t n) (SparseGapGrid.t n) ∈ D}.Finite := by
      refine Set.Subsingleton.finite fun n₁ hn₁ n₂ hn₂ ↦ ?_
      obtain ⟨m₁, hm₁⟩ := hn₁
      obtain ⟨m₂, hm₂⟩ := hn₂
      have hi1 := congrArg (fun p : SparseGapGrid.X ↦ p.val.i) hm₁
      have hj1 := congrArg (fun p : SparseGapGrid.X ↦ p.val.j) hm₁
      have hi2 := congrArg (fun p : SparseGapGrid.X ↦ p.val.i) hm₂
      have hj2 := congrArg (fun p : SparseGapGrid.X ↦ p.val.j) hm₂
      simp only [SparseGapGrid.shift] at hi1 hj1 hi2 hj2
      have hdiff : (k m₁ : ℤ) - ((m₁ : ℤ) + 2) = (k m₂ : ℤ) - ((m₂ : ℤ) + 2) := by omega
      have hm : m₁ = m₂ := hk_gap.injective hdiff
      subst hm
      exact sparseGapGrid_t_strictMono.injective (by omega)
    obtain ⟨B, hB⟩ := hfin.bddAbove
    exact eventually_atTop.mpr ⟨B + 1, fun n hn hmem ↦ absurd (hB hmem) (by omega)⟩
  filter_upwards [h1, h2, h3] with n hn1 hn2 hn3
  exact ⟨hn1, hn2, hn3⟩

/-- `SparseGapGrid.X` is not first countable. -/
theorem sparseGapGrid_not_firstCountableTopology :
    ¬FirstCountableTopology SparseGapGrid.X := by
  intro hfc
  let o : SparseGapGrid.X := ⟨⟨0, 0⟩⟩
  obtain ⟨U, hU_basis⟩ := Filter.exists_antitone_basis (𝓝 o)
  have hstep : ∀ m B : ℕ, ∃ r : ℕ, B < r ∧ (⟨⟨(m : ℤ) + 2, (r : ℤ)⟩⟩ : SparseGapGrid.X) ∈ U m := by
    intro m B
    obtain ⟨V, hVU, hVo, hoV⟩ := mem_nhds_iff.mp (hU_basis.mem m)
    have hle : o.val ≤ (⟨⟨(m : ℤ) + 2, 0⟩⟩ : SparseGapGrid.X).val := by
      rw [gapGrid_le_iff]; exact ⟨by dsimp only [o]; omega, Or.inl rfl⟩
    obtain ⟨r, hr1, hr2⟩ := ((eventually_gt_atTop B).and (hVo o hoV ⟨⟨(m : ℤ) + 2, 0⟩⟩ hle)).exists
    exact ⟨r, hr1, hVU (by simpa only [shift, add_zero, zero_add] using hr2.2.1)⟩
  let k : ℕ → ℕ :=
    Nat.rec (Classical.choose (hstep 0 5))
      (fun m prev ↦ Classical.choose (hstep (m + 1) (max (prev + 2) (2 * (m + 1) + 5))))
  have hk_mem : ∀ m : ℕ, (⟨⟨(m : ℤ) + 2, Int.ofNat (k m)⟩⟩ : SparseGapGrid.X) ∈ U m := by
    intro m; cases m with
    | zero => exact (Classical.choose_spec (hstep 0 5)).2
    | succ m =>
      exact (Classical.choose_spec (hstep (m + 1) (max (k m + 2) (2 * (m + 1) + 5)))).2
  have hk_succ : ∀ m : ℕ, k m + 2 < k (m + 1) := fun m ↦
    lt_of_le_of_lt (le_max_left _ _)
      (Classical.choose_spec (hstep (m + 1) (max (k m + 2) (2 * (m + 1) + 5)))).1
  have hk_inc : StrictMono k := strictMono_nat_of_lt_succ fun m ↦ by have := hk_succ m; omega
  have hk_gap : StrictMono fun m : ℕ ↦ (Nat.cast (k m) : ℤ) - ((m : ℤ) + 2) :=
    strictMono_nat_of_lt_succ fun m ↦ by have := hk_succ m; omega
  let D : Set SparseGapGrid.X := {p | ∃ m : ℕ, p = ⟨⟨(m : ℤ) + 2, (Nat.cast (k m) : ℤ)⟩⟩}
  have hDc_open : IsOpen Dᶜ := fun _ _ y _ ↦
    sparseGapGrid_fast_set_tails k hk_inc hk_gap y
  have hoDc : o ∈ Dᶜ := by
    rintro ⟨m, hm⟩
    have := congrArg (fun p : SparseGapGrid.X ↦ p.val.i) hm
    simp only [o] at this; omega
  obtain ⟨m, hm⟩ := hU_basis.mem_iff.mp (hDc_open.mem_nhds hoDc)
  exact hm (hk_mem m) ⟨m, rfl⟩

/-- `SparseGapGrid.X` is not weakly locally compact. -/
theorem sparseGapGrid_not_weaklyLocallyCompactSpace :
    ¬WeaklyLocallyCompactSpace SparseGapGrid.X := by
  intro h
  let o : SparseGapGrid.X := ⟨⟨0, 0⟩⟩
  obtain ⟨K, hKc, hKnhds⟩ := h.exists_compact_mem_nhds o
  obtain ⟨U, hUK, hUo, hoU⟩ := mem_nhds_iff.mp hKnhds
  have hstep : ∀ m B : ℕ, ∃ r : ℕ, B < r ∧ (⟨⟨(m : ℤ) + 2, (r : ℤ)⟩⟩ : SparseGapGrid.X) ∈ U := by
    intro m B
    have hle : o.val ≤ (⟨⟨(m : ℤ) + 2, 0⟩⟩ : SparseGapGrid.X).val := by
      rw [gapGrid_le_iff]; exact ⟨by dsimp only [o]; omega, Or.inl rfl⟩
    obtain ⟨r, hr1, hr2⟩ := ((eventually_gt_atTop B).and (hUo o hoU ⟨⟨(m : ℤ) + 2, 0⟩⟩ hle)).exists
    exact ⟨r, hr1, by simpa only [shift, add_zero, zero_add] using hr2.2.1⟩
  let k : ℕ → ℕ :=
    Nat.rec (Classical.choose (hstep 0 5))
      (fun m prev ↦ Classical.choose (hstep (m + 1) (max (prev + 2) (2 * (m + 1) + 5))))
  have hk_mem : ∀ m : ℕ, (⟨⟨(m : ℤ) + 2, Int.ofNat (k m)⟩⟩ : SparseGapGrid.X) ∈ U := by
    intro m; cases m with
    | zero => exact (Classical.choose_spec (hstep 0 5)).2
    | succ m =>
      exact (Classical.choose_spec (hstep (m + 1) (max (k m + 2) (2 * (m + 1) + 5)))).2
  have hk_succ : ∀ m : ℕ, k m + 2 < k (m + 1) := fun m ↦
    lt_of_le_of_lt (le_max_left _ _)
      (Classical.choose_spec (hstep (m + 1) (max (k m + 2) (2 * (m + 1) + 5)))).1
  have hk_inc : StrictMono k := strictMono_nat_of_lt_succ fun m ↦ by have := hk_succ m; omega
  have hk_gap : StrictMono fun m : ℕ ↦ (Nat.cast (k m) : ℤ) - ((m : ℤ) + 2) :=
    strictMono_nat_of_lt_succ fun m ↦ by have := hk_succ m; omega
  let D : Set SparseGapGrid.X := {p | ∃ m : ℕ, p = ⟨⟨(m : ℤ) + 2, (Nat.cast (k m) : ℤ)⟩⟩}
  have hDc_open : IsOpen Dᶜ := fun _ _ y _ ↦
    sparseGapGrid_fast_set_tails k hk_inc hk_gap y
  have hins_open : ∀ m : ℕ,
      IsOpen (insert (⟨⟨(m : ℤ) + 2, (Nat.cast (k m) : ℤ)⟩⟩ : SparseGapGrid.X) Dᶜ) := by
    intro m _ _ y _
    filter_upwards [sparseGapGrid_fast_set_tails k hk_inc hk_gap y] with n hn
    exact ⟨Or.inr hn.1, Or.inr hn.2.1, Or.inr hn.2.2⟩
  let W : Option ℕ → Set SparseGapGrid.X
    | none => Dᶜ
    | some m => insert ⟨⟨(m : ℤ) + 2, (Nat.cast (k m) : ℤ)⟩⟩ Dᶜ
  have hWo : ∀ i, IsOpen (W i) := fun i ↦ by cases i <;> [exact hDc_open; exact hins_open _]
  have hcov : K ⊆ ⋃ i, W i := by
    intro x _
    by_cases hxD : x ∈ D
    · obtain ⟨m, rfl⟩ := hxD
      exact mem_iUnion.mpr ⟨some m, Or.inl rfl⟩
    · exact mem_iUnion.mpr ⟨none, hxD⟩
  obtain ⟨t, ht⟩ := hKc.elim_finite_subcover W hWo hcov
  let M := t.sup (fun i ↦ i.getD 0) + 1
  have hMmem : (⟨⟨(M : ℤ) + 2, (Nat.cast (k M) : ℤ)⟩⟩ : SparseGapGrid.X) ∈ K := hUK (hk_mem M)
  obtain ⟨i, hi, hMi⟩ := mem_iUnion₂.mp (ht hMmem)
  cases i with
  | none => exact hMi ⟨M, rfl⟩
  | some m =>
    rcases hMi with heq | hnotD
    · have hmM : m = M := by
        have := congrArg (fun p : SparseGapGrid.X ↦ p.val.i) heq
        simp only at this; omega
      subst hmM
      have hle : M ≤ t.sup (fun i ↦ i.getD 0) :=
        Finset.le_sup (f := fun i : Option ℕ ↦ i.getD 0) hi
      omega
    · exact hnotD ⟨M, rfl⟩

/-- `SparseGapGrid.X` is not biconnected. -/
theorem sparseGapGrid_not_biconnectedSpace : ¬BiconnectedSpace SparseGapGrid.X := by
  have : PreirreducibleSpace SparseGapGrid.X := SparseGapGrid.hyperconnected
  let S : Set SparseGapGrid.X := {p | Even p.val.i}
  refine not_biconnectedSpace_of_two_dense S ?_ ?_ ?_ ?_
  · intro U hU ⟨x, hx⟩
    obtain ⟨n, hn⟩ := (hU x hx x le_rfl).exists
    obtain ⟨m, hm1, hm2⟩ := ((eventually_ge_atTop (n + 1)).and (hU x hx x le_rfl)).exists
    by_cases hpar : Even (x.val.i + (m : ℤ))
    · exact ⟨SparseGapGrid.shift x m 0, hm2.1, hpar⟩
    · obtain ⟨m', hm'1, hm'2⟩ := ((eventually_ge_atTop (m + 1)).and (hU x hx x le_rfl)).exists
      -- Pick the one with even `i` among `m'` and `m' + 1`? Better: pick `2 * k`!
      obtain ⟨N, hN⟩ := eventually_atTop.mp (hU x hx x le_rfl)
      by_cases hxe : Even x.val.i
      · obtain ⟨r, hr⟩ := hxe
        exact ⟨SparseGapGrid.shift x (2 * N) 0, (hN (2 * N) (by omega)).1,
          ⟨r + N, by simp only [shift, add_zero]; omega⟩⟩
      · obtain ⟨r, hr⟩ := Int.not_even_iff_odd.mp hxe
        exact ⟨SparseGapGrid.shift x (2 * N + 1) 0, (hN (2 * N + 1) (by omega)).1,
          ⟨r + N + 1, by simp only [shift, add_zero]; omega⟩⟩
  · intro U hU ⟨x, hx⟩
    obtain ⟨N, hN⟩ := eventually_atTop.mp (hU x hx x le_rfl)
    by_cases hxe : Even x.val.i
    · obtain ⟨r, hr⟩ := hxe
      refine ⟨SparseGapGrid.shift x (2 * N + 1) 0, (hN (2 * N + 1) (by omega)).1, ?_⟩
      rintro ⟨s, hs⟩; simp only [SparseGapGrid.shift] at hs; omega
    · obtain ⟨r, hr⟩ := Int.not_even_iff_odd.mp hxe
      refine ⟨SparseGapGrid.shift x (2 * N) 0, (hN (2 * N) (by omega)).1, ?_⟩
      rintro ⟨s, hs⟩; simp only [SparseGapGrid.shift] at hs; omega
  · intro hsub
    have := hsub (show (⟨⟨0, 0⟩⟩ : SparseGapGrid.X) ∈ S from ⟨0, rfl⟩)
      (show (⟨⟨2, 0⟩⟩ : SparseGapGrid.X) ∈ S from ⟨1, rfl⟩)
    have : (0 : ℤ) = 2 := congrArg (fun p : SparseGapGrid.X ↦ p.val.i) this
    omega
  · intro hsub
    have h1 : (⟨⟨1, 0⟩⟩ : SparseGapGrid.X) ∈ Sᶜ := by rintro ⟨r, hr⟩; simp only at hr; omega
    have h3 : (⟨⟨3, 0⟩⟩ : SparseGapGrid.X) ∈ Sᶜ := by rintro ⟨r, hr⟩; simp only at hr; omega
    have := hsub h1 h3
    have : (1 : ℤ) = 3 := congrArg (fun p : SparseGapGrid.X ↦ p.val.i) this
    omega

/-- `SparseGapGrid.X` is not coherent. -/
theorem sparseGapGrid_not_coherentSpace : ¬CoherentSpace SparseGapGrid.X := by
  intro hc
  let x₁ : SparseGapGrid.X := ⟨⟨0, 0⟩⟩
  let x₂ : SparseGapGrid.X := ⟨⟨0, 1⟩⟩
  let base : SparseGapGrid.X := ⟨⟨0, 3⟩⟩
  let v : ℕ → SparseGapGrid.X := fun n ↦
    SparseGapGrid.shift base (SparseGapGrid.t n) (SparseGapGrid.t n)
  have h1 : x₁.val ≤ base.val := by rw [gapGrid_le_iff]; exact ⟨le_rfl, Or.inr (by decide)⟩
  have h2 : x₂.val ≤ base.val := by rw [gapGrid_le_iff]; exact ⟨le_rfl, Or.inr (by decide)⟩
  have hK1 : IsCompact (insert x₁ (range v)) :=
    (sparseGapGrid_tendsto_diag h1).isCompact_insert_range
  have hK2 : IsCompact (insert x₂ (range v)) :=
    (sparseGapGrid_tendsto_diag h2).isCompact_insert_range
  have hsat : ∀ S : Set SparseGapGrid.X, IsSaturated S := fun S ↦ by
    apply Subset.antisymm _ (subset_saturation S)
    intro y hy
    obtain ⟨z, hz, hzy⟩ := mem_saturation_iff.mp hy
    have hzeq : z = y :=
      ((t1Space_iff_specializes_imp_eq.mp inferInstance) (specLE_iff_specializes.mp hzy)).symm
    exact hzeq ▸ hz
  have hK12 : IsCompact (insert x₁ (range v) ∩ insert x₂ (range v)) :=
    hc.isCompact_inter _ _ hK1 (hsat _) hK2 (hsat _)
  have heq : insert x₁ (range v) ∩ insert x₂ (range v) = range v := by
    ext p
    constructor
    · rintro ⟨hp1 | hp, hp2 | hp'⟩
      · exfalso
        have : (0 : ℤ) = 1 := congrArg (fun q : SparseGapGrid.X ↦ q.val.j) (hp1.symm.trans hp2)
        omega
      · exact hp'
      · exact hp
      · exact hp
    · intro hp; exact ⟨Or.inr hp, Or.inr hp⟩
  rw [heq] at hK12
  -- Each `v m` is isolated in `range v` by `insert (v m) ({w | (v m).val ≤ w.val} \ range v)`.
  have hVo : ∀ m : ℕ,
      IsOpen (insert (v m) ({w : SparseGapGrid.X | (v m).val ≤ w.val} \ range v)) := by
    intro m z hz y hzy
    have hvy : (v m).val ≤ y.val := by
      rcases hz with rfl | ⟨hvz, _⟩
      · exact hzy
      · exact hvz.trans hzy
    have hyi : 2 ≤ y.val.i := by
      have htm := sparseGapGrid_t_ge m
      have := (gapGrid_le_iff.mp hvy).1
      simp only [v, SparseGapGrid.shift, base] at this
      omega
    have h1 : ∀ᶠ n : ℕ in atTop, SparseGapGrid.shift y n 0 ∉ range v := by
      have hfin : {n : ℕ | SparseGapGrid.shift y n 0 ∈ range v}.Finite := by
        refine Set.Subsingleton.finite fun n₁ ⟨k₁, hk₁⟩ n₂ ⟨k₂, hk₂⟩ ↦ ?_
        have hj1 := congrArg (fun p : SparseGapGrid.X ↦ p.val.j) hk₁
        have hj2 := congrArg (fun p : SparseGapGrid.X ↦ p.val.j) hk₂
        simp only [v, SparseGapGrid.shift, base] at hj1 hj2
        have hk : k₁ = k₂ := sparseGapGrid_t_strictMono.injective (by omega)
        subst hk
        have hi1 := congrArg (fun p : SparseGapGrid.X ↦ p.val.i) hk₁
        have hi2 := congrArg (fun p : SparseGapGrid.X ↦ p.val.i) hk₂
        simp only [v, SparseGapGrid.shift, base] at hi1 hi2
        omega
      obtain ⟨B, hB⟩ := hfin.bddAbove
      exact eventually_atTop.mpr ⟨B + 1, fun n hn hmem ↦ absurd (hB hmem) (by omega)⟩
    have h2 : ∀ᶠ n : ℕ in atTop, SparseGapGrid.shift y 0 n ∉ range v := by
      have hfin : {n : ℕ | SparseGapGrid.shift y 0 n ∈ range v}.Finite := by
        refine Set.Subsingleton.finite fun n₁ ⟨k₁, hk₁⟩ n₂ ⟨k₂, hk₂⟩ ↦ ?_
        have hi1 := congrArg (fun p : SparseGapGrid.X ↦ p.val.i) hk₁
        have hi2 := congrArg (fun p : SparseGapGrid.X ↦ p.val.i) hk₂
        simp only [v, SparseGapGrid.shift, base] at hi1 hi2
        have hk : k₁ = k₂ := sparseGapGrid_t_strictMono.injective (by omega)
        subst hk
        have hj1 := congrArg (fun p : SparseGapGrid.X ↦ p.val.j) hk₁
        have hj2 := congrArg (fun p : SparseGapGrid.X ↦ p.val.j) hk₂
        simp only [v, SparseGapGrid.shift, base] at hj1 hj2
        omega
      obtain ⟨B, hB⟩ := hfin.bddAbove
      exact eventually_atTop.mpr ⟨B + 1, fun n hn hmem ↦ absurd (hB hmem) (by omega)⟩
    have h3 : ∀ᶠ n : ℕ in atTop,
        SparseGapGrid.shift y (SparseGapGrid.t n) (SparseGapGrid.t n) ∉ range v := by
      filter_upwards [eventually_ge_atTop y.val.i.toNat] with n hn
      rintro ⟨k, hk⟩
      have hi := congrArg (fun p : SparseGapGrid.X ↦ p.val.i) hk
      simp only [v, SparseGapGrid.shift, base] at hi
      have hkn : n < k := by
        by_contra hle; push Not at hle
        have := sparseGapGrid_t_strictMono.monotone hle
        omega
      have hgap : SparseGapGrid.t n + 2 * (n : ℤ) + 4 ≤ SparseGapGrid.t k := by
        have h1 : SparseGapGrid.t (n + 1) ≤ SparseGapGrid.t k :=
          sparseGapGrid_t_strictMono.monotone hkn
        rw [SparseGapGrid.t] at h1; omega
      omega
    filter_upwards [eventually_ge_atTop 2, h1, h2, h3] with n hn hn1 hn2 hn3
    have htn := sparseGapGrid_t_ge n
    have hle1 : (v m).val ≤ (SparseGapGrid.shift y n 0).val :=
      hvy.trans (by rw [gapGrid_le_iff]; simp [SparseGapGrid.shift])
    have hle2 : (v m).val ≤ (SparseGapGrid.shift y 0 n).val :=
      hvy.trans (by rw [gapGrid_le_iff]; simp [SparseGapGrid.shift]; omega)
    have hle3 : (v m).val ≤ (SparseGapGrid.shift y (SparseGapGrid.t n) (SparseGapGrid.t n)).val :=
      hvy.trans (by rw [gapGrid_le_iff]; simp [SparseGapGrid.shift]; omega)
    exact ⟨Or.inr ⟨hle1, hn1⟩, Or.inr ⟨hle2, hn2⟩, Or.inr ⟨hle3, hn3⟩⟩
  obtain ⟨s, hs⟩ := hK12.elim_finite_subcover
    (fun m ↦ insert (v m) ({w : SparseGapGrid.X | (v m).val ≤ w.val} \ range v))
    hVo (fun p ⟨m, hm⟩ ↦ mem_iUnion.mpr ⟨m, hm ▸ Or.inl rfl⟩)
  let M := s.sup id + 1
  obtain ⟨m, hm, hMm⟩ := mem_iUnion₂.mp (hs (mem_range_self M))
  rcases hMm with heq | ⟨_, hnot⟩
  · have hmM : M = m := by
      have := congrArg (fun p : SparseGapGrid.X ↦ p.val.i) heq
      simp only [v, SparseGapGrid.shift, base] at this
      exact sparseGapGrid_t_strictMono.injective (by omega)
    have hle : m ≤ s.sup id := Finset.le_sup (f := id) hm
    omega
  · exact hnot (mem_range_self M)

end SparseGapGrid

/-! ### 5. Chen's compact second-countable core-compact non-sober dcpo (`ChenDcpo`) -/

section ChenDcpo

open TopologyByExample.Chen TopologyByExample.ChenDcpo

/-- `ChenDcpo` is ultraconnected: the bottom point `ground (fun _ ↦ Finset.univ)` belongs to
the closure of every point. -/
theorem chenDcpo_ultraconnectedSpace : UltraconnectedSpace ChenDcpo where
  closure_inter_closure_nonempty a b := by
    let p : ChenDcpo := ChenDcpo.ground fun _ ↦ Finset.univ
    have hmem : ∀ x : ChenDcpo, p ∈ closure ({x} : Set ChenDcpo) := fun x ↦
      specializes_iff_mem_closure.mp (specLE_iff_specializes.mp (ChenDcpo.spec_iff.mpr
        ⟨x.val.low, fun _ ↦ Finset.subset_univ _⟩))
    exact ⟨p, hmem a, hmem b⟩

/-- `ChenDcpo` is not completely normal. -/
theorem chenDcpo_not_completelyNormalSpace : ¬CompletelyNormalSpace ChenDcpo := by
  intro hcn
  let p : ChenDcpo := ChenDcpo.ground fun _ ↦ Finset.univ
  let S : Set ChenDcpo := {p}ᶜ
  have : NormalSpace S := inferInstance
  let c0 : Letter 0 := ⟨0, by decide⟩
  let c1 : Letter 0 := ⟨1, by decide⟩
  let x0 : ChenDcpo := ChenDcpo.ground fun j ↦
    if hj : j = 0 then Finset.univ.erase (hj ▸ c0) else Finset.univ
  let x1 : ChenDcpo := ChenDcpo.ground fun j ↦
    if hj : j = 0 then Finset.univ.erase (hj ▸ c1) else Finset.univ
  have hx0p : x0 ≠ p := by
    intro h
    have := congrArg (fun z : ChenDcpo ↦ c0 ∈ z.val.A 0) h
    simp only [ground, floorPt, ↓reduceDIte, Finset.mem_erase, ne_eq, not_true_eq_false,
        Finset.mem_univ, and_true, eq_iff_iff, iff_true, x0, p] at this
  have hx1p : x1 ≠ p := by
    intro h
    have := congrArg (fun z : ChenDcpo ↦ c1 ∈ z.val.A 0) h
    simp only [ground, floorPt, ↓reduceDIte, Finset.mem_erase, ne_eq, not_true_eq_false,
        Finset.mem_univ, and_true, eq_iff_iff, iff_true, x1, p] at this
  have hx01 : x0 ≠ x1 := by
    intro h
    have := congrArg (fun z : ChenDcpo ↦ c0 ∈ z.val.A 0) h
    simp only [ground, floorPt, ↓reduceDIte, Finset.mem_erase, ne_eq, not_true_eq_false,
        Finset.mem_univ, and_true, Fin.mk.injEq, zero_ne_one, not_false_eq_true, and_self,
        eq_iff_iff, iff_true, x0, c0, x1, c1] at this
  have hcl_sing : ∀ (c : Letter 0),
      let x : ChenDcpo := ChenDcpo.ground fun j ↦
        if hj : j = 0 then Finset.univ.erase (hj ▸ c) else Finset.univ
      IsClosed ({y : S | y.val = x}) := by
    intro c x
    have hcl : IsClosed (Iic x) := by
      have : Iic x = closure {x} := by
        ext y
        rw [mem_Iic, ← ChenDcpo.spec_iff, specLE_iff_specializes, specializes_iff_mem_closure]
      rw [this]; exact isClosed_closure
    have heq : {y : S | y.val = x} = (Subtype.val : S → ChenDcpo) ⁻¹' Iic x := by
      ext ⟨y, hy⟩
      simp only [Set.mem_ofPred_eq, mem_preimage, mem_Iic]
      constructor
      · rintro rfl; exact le_rfl
      · intro hle
        have hy0 : y.val.h = 0 := le_antisymm hle.1 y.val.low
        have hyA : ∀ j ≠ 0, y.val.A j = Finset.univ := fun j hj ↦
          Finset.eq_univ_iff_forall.mpr fun a ↦
            (by simpa [x, ChenDcpo.ground, floorPt, hj] using hle.2 j : Finset.univ ⊆ y.val.A j)
              (Finset.mem_univ a)
        have h0sub : Finset.univ.erase c ⊆ y.val.A 0 := by
          simpa [x, ChenDcpo.ground, floorPt] using hle.2 0
        by_cases hc : c ∈ y.val.A 0
        · exfalso
          apply hy
          apply ChenDcpo.ext
          cases y with
          | mk yv _ =>
            cases yv with
            | mk yh yA ylow yhigh =>
              dsimp only [ground, floorPt, p] at hy0 hyA h0sub hc ⊢
              subst hy0
              congr 1
              funext j
              by_cases hj : j = 0
              · subst hj
                exact Finset.eq_univ_iff_forall.mpr fun a ↦
                  if ha : a = c then ha ▸ hc
                  else h0sub (Finset.mem_erase.mpr ⟨ha, Finset.mem_univ a⟩)
              · exact hyA j hj
        · apply ChenDcpo.ext
          cases y with
          | mk yv _ =>
            cases yv with
            | mk yh yA ylow yhigh =>
              dsimp only [ground, floorPt, x] at hy0 hyA h0sub hc ⊢
              subst hy0
              congr 1
              funext j
              by_cases hj : j = 0
              · subst hj
                ext a
                simp only [dite_true, Finset.mem_erase, Finset.mem_univ, and_true]
                exact ⟨fun ha hca ↦ hc (hca ▸ ha),
                  fun hne ↦ h0sub (Finset.mem_erase.mpr ⟨hne, Finset.mem_univ a⟩)⟩
              · simp only [hyA j hj, hj, ↓reduceDIte]
    rw [heq]
    exact hcl.preimage continuous_subtypeVal
  let s0 : S := ⟨x0, hx0p⟩
  let s1 : S := ⟨x1, hx1p⟩
  have hF0 : IsClosed ({s0} : Set S) := by
    have heq : ({s0} : Set S) = {y : S | y.val = x0} := by
      ext y; simp only [mem_singleton_iff, Set.mem_ofPred_eq, Subtype.ext_iff, s0]
    rw [heq]; exact hcl_sing c0
  have hF1 : IsClosed ({s1} : Set S) := by
    have heq : ({s1} : Set S) = {y : S | y.val = x1} := by
      ext y; simp only [mem_singleton_iff, Set.mem_ofPred_eq, Subtype.ext_iff, s1]
    rw [heq]; exact hcl_sing c1
  have hdisj : Disjoint ({s0} : Set S) {s1} :=
    disjoint_singleton.mpr (fun h ↦ hx01 (congrArg Subtype.val h))
  obtain ⟨U, V, hUo, hVo, hs0U, hs1V, hUV⟩ := normal_separation hF0 hF1 hdisj
  rw [isOpen_induced_iff] at hUo hVo
  obtain ⟨U', hU'o, rfl⟩ := hUo
  obtain ⟨V', hV'o, rfl⟩ := hVo
  obtain ⟨t1, ht1, n1, hn1⟩ := hU'o x0 (hs0U rfl)
  obtain ⟨t2, ht2, n2, hn2⟩ := hV'o x1 (hs1V rfl)
  obtain ⟨q, hq0, hq1⟩ :=
    exists_rat_btwn (max_lt (max_lt (ht1.trans x0.val.high) (ht2.trans x1.val.high)) zero_lt_one)
  have hf : Fits 1 (fun _ ↦ ∅) := fun j ↦ by simpa only [Finset.card_empty] using cap_pos 1 j
  obtain ⟨z, hzh, _, hzm⟩ := ChenDcpo.realize (max n1 n2)
    ((le_max_right _ _).trans_lt hq0) hq1 le_rfl hf
  have hzp : z ≠ p := by
    intro h
    have h0 : z.val.h = 0 := congrArg (fun w : ChenDcpo ↦ w.val.h) h
    linarith [(le_max_right _ _).trans_lt hq0]
  have hzU : (⟨z, hzp⟩ : S) ∈ Subtype.val ⁻¹' U' :=
    hn1 ⟨by linarith [le_max_left (max t1 t2) 0, le_max_left t1 t2],
      fun j hj ↦ by simp only [hzm j (hj.trans_le (le_max_left _ _)), Finset.empty_subset]⟩
  have hzV : (⟨z, hzp⟩ : S) ∈ Subtype.val ⁻¹' V' :=
    hn2 ⟨by linarith [le_max_left (max t1 t2) 0, le_max_right t1 t2],
      fun j hj ↦ by simp only [hzm j (hj.trans_le (le_max_right _ _)), Finset.empty_subset]⟩
  exact Set.disjoint_left.mp hUV hzU hzV

/-- `ChenDcpo` has the cardinality of the continuum. -/
theorem chenDcpo_card_eq : #ChenDcpo = 𝔠 := by
  apply le_antisymm
  · obtain ⟨B, hBc, _, hB⟩ := TopologicalSpace.exists_countable_basis ChenDcpo
    have hinj : Function.Injective (fun x : ChenDcpo ↦ {U : B | x ∈ U.val}) := by
      intro x y h
      apply T0Space.t0
      rw [inseparable_iff_forall_isOpen]
      intro U hU
      rw [hB.isOpen_iff] at hU
      constructor <;> intro hx
      · obtain ⟨V, hVB, hxV, hVU⟩ := hU _ hx
        have hyV : y ∈ V := by
          have := Set.ext_iff.mp h ⟨V, hVB⟩
          exact this.mp hxV
        exact hVU hyV
      · obtain ⟨V, hVB, hyV, hVU⟩ := hU _ hx
        have hxV : x ∈ V := by
          have := Set.ext_iff.mp h ⟨V, hVB⟩
          exact this.mpr hyV
        exact hVU hxV
    calc #ChenDcpo ≤ #(Set B) := Cardinal.mk_le_of_injective hinj
      _ = 2 ^ #B := Cardinal.mk_set
      _ ≤ 2 ^ ℵ₀ := Cardinal.power_le_power_left (by norm_num)
          (Cardinal.le_aleph0_iff_set_countable.mpr hBc)
      _ = 𝔠 := Cardinal.two_power_aleph0
  · let f : (ℕ → Bool) → ChenDcpo := fun g ↦
      ChenDcpo.ground fun j ↦
        if g j then {⟨0, by cases j <;> [decide; exact Nat.pos_of_ne_zero (by simp [size])]⟩}
        else ∅
    have hinj : Function.Injective f := by
      intro g₁ g₂ h
      funext j
      have hj := congrArg (fun z : ChenDcpo ↦
        (⟨0, by cases j <;> [decide; exact Nat.pos_of_ne_zero (by simp [size])]⟩ : Letter j) ∈
          z.val.A j) h
      simp only [f, ChenDcpo.ground, floorPt] at hj
      cases h1 : g₁ j <;> cases h2 : g₂ j <;> simp [h1, h2] at hj ⊢
    calc 𝔠 = #(ℕ → Bool) := by
          rw [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat]
          simp only [Cardinal.lift_uzero]
          exact Cardinal.two_power_aleph0.symm
      _ ≤ #ChenDcpo := Cardinal.mk_le_of_injective hinj

/-- `ChenDcpo` has no countable dispersion set: removing any countable set from the ground
layer still leaves a nontrivial hyperconnected subspace. -/
theorem chenDcpo_not_hasCountableDispersionSet : ¬HasCountableDispersionSet ChenDcpo := by
  intro ⟨D, hDc, hDt⟩
  let G : Set ChenDcpo := range ChenDcpo.ground \ D
  have hmk_bool : #(ℕ → Bool) = 𝔠 := by
    rw [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat]
    simp only [Cardinal.lift_uzero]
    exact Cardinal.two_power_aleph0
  have huncount_bool : ¬Countable (ℕ → Bool) := by
    intro hc
    have hle : #(ℕ → Bool) ≤ ℵ₀ := Cardinal.mk_le_aleph0
    rw [hmk_bool] at hle
    exact Cardinal.aleph0_lt_continuum.not_ge hle
  have hmk_cyl : ∀ N : ℕ, ∃ z ∈ G, z.val.h = 0 ∧ ∀ j < N, z.val.A j = ∅ := by
    intro N
    let f : (ℕ → Bool) → ChenDcpo := fun g ↦
      ChenDcpo.ground fun j ↦
        if j < N then ∅
        else if g (j - N) then
          {⟨0, by cases j <;> [decide; exact Nat.pos_of_ne_zero (by simp [size])]⟩}
        else ∅
    have hinj : Function.Injective f := by
      intro g₁ g₂ h
      funext k
      have hj := congrArg (fun z : ChenDcpo ↦
        (⟨0, by cases (k + N) <;> [decide; exact Nat.pos_of_ne_zero (by simp [size])]⟩ :
          Letter (k + N)) ∈ z.val.A (k + N)) h
      simp only [f, ChenDcpo.ground, floorPt, show ¬(k + N < N) by omega, ↓reduceIte,
        Nat.add_sub_cancel] at hj
      cases h1 : g₁ k <;> cases h2 : g₂ k <;> simp [h1, h2] at hj ⊢
    by_contra hno
    push Not at hno
    have hsub : range f ⊆ D := by
      rintro _ ⟨g, rfl⟩
      by_contra hgD
      obtain ⟨j, hjN, hjne⟩ := hno (f g) ⟨mem_range_self _, hgD⟩ rfl
      have hjeq : (f g).val.A j = ∅ := by simp only [ground, floorPt, hjN, ↓reduceIte, f]
      rw [hjeq] at hjne
      exact Finset.not_nonempty_empty hjne
    have : Countable (range f) := (hDc.mono hsub).to_subtype
    exact huncount_bool (Function.Injective.countable
      (f := fun g ↦ (⟨f g, mem_range_self g⟩ : range f)) fun a b h ↦ hinj (congrArg Subtype.val h))
  have hGconn : IsPreconnected G := by
    intro U V hU hV _ ⟨x, hxG, hxU⟩ ⟨y, hyG, hyV⟩
    obtain ⟨t1, ht1, n1, hn1⟩ := hU x hxU
    obtain ⟨t2, ht2, n2, hn2⟩ := hV y hyV
    obtain ⟨A1, rfl⟩ := hxG.1
    obtain ⟨A2, rfl⟩ := hyG.1
    obtain ⟨z, hzG, hzh, hzm⟩ := hmk_cyl (max n1 n2)
    have hzU : z ∈ U := hn1 ⟨by linarith [show (ChenDcpo.ground A1).val.h = 0 from rfl],
      fun j hj ↦ by simp only [hzm j (hj.trans_le (le_max_left _ _)), Finset.empty_subset]⟩
    have hzV : z ∈ V := hn2 ⟨by linarith [show (ChenDcpo.ground A2).val.h = 0 from rfl],
      fun j hj ↦ by simp only [hzm j (hj.trans_le (le_max_right _ _)), Finset.empty_subset]⟩
    exact ⟨z, hzG, hzU, hzV⟩
  have hGsub : G.Subsingleton := hDt G (fun _ h ↦ h.2) hGconn
  obtain ⟨z1, hz1G, _, _⟩ := hmk_cyl 0
  let D' : Set ChenDcpo := insert z1 D
  have hD'c : D'.Countable := hDc.insert z1
  let f : (ℕ → Bool) → ChenDcpo := fun g ↦
    ChenDcpo.ground fun j ↦
      if g j then {⟨0, by cases j <;> [decide; exact Nat.pos_of_ne_zero (by simp [size])]⟩} else ∅
  have hinj : Function.Injective f := by
    intro g₁ g₂ h
    funext j
    have hj := congrArg (fun z : ChenDcpo ↦
      (⟨0, by cases j <;> [decide; exact Nat.pos_of_ne_zero (by simp [size])]⟩ : Letter j) ∈
        z.val.A j) h
    simp only [f, ChenDcpo.ground, floorPt] at hj
    cases h1 : g₁ j <;> cases h2 : g₂ j <;> simp [h1, h2] at hj ⊢
  have hex : ∃ g, f g ∉ D' := by
    by_contra hno
    push Not at hno
    have : Countable D' := hD'c.to_subtype
    exact huncount_bool (Function.Injective.countable (f := fun g ↦ (⟨f g, hno g⟩ : D'))
      fun a b h ↦ hinj (congrArg Subtype.val h))
  obtain ⟨g, hg⟩ := hex
  have hz2G : f g ∈ G := ⟨mem_range_self _, fun h ↦ hg (Or.inr h)⟩
  exact hg (Or.inl (hGsub hz2G hz1G))

/-- `ChenDcpo` is not biconnected. -/
theorem chenDcpo_not_biconnectedSpace : ¬BiconnectedSpace ChenDcpo := by
  let S : Set ChenDcpo := {x | ∃ m : ℕ, 0 < m ∧ x.val.h = ((2 * m - 1 : ℕ) : ℝ) / (2 * m : ℕ)}
  refine not_biconnectedSpace_of_two_dense S ?_ ?_ ?_ ?_
  · intro U hU ⟨x, hx⟩
    obtain ⟨t, ht, n, hn⟩ := hU x hx
    have hlt : max t 0 < 1 := max_lt (ht.trans x.val.high) zero_lt_one
    obtain ⟨k, hk⟩ := exists_nat_gt (1 / (1 - max t 0))
    let m : ℕ := max k 1
    let q : ℚ := ((2 * m - 1 : ℕ) : ℚ) / (2 * m : ℕ)
    have hq_pos : 0 < (q : ℝ) := by
      have : (q : ℝ) = ((2 * m - 1 : ℕ) : ℝ) / (2 * m : ℕ) := by push_cast [q]; rfl
      rw [this]
      exact div_pos (by exact_mod_cast (show 0 < 2 * m - 1 by omega))
        (by exact_mod_cast (show 0 < 2 * m by omega))
    have hq_lt1 : (q : ℝ) < 1 := by
      have hm1 : (1 : ℝ) ≤ m := by exact_mod_cast (le_max_right k 1)
      have : (q : ℝ) = ((2 * m - 1 : ℕ) : ℝ) / (2 * m : ℕ) := by push_cast [q]; rfl
      rw [this, div_lt_one (by positivity)]
      have hcast : ((2 * m - 1 : ℕ) : ℝ) = 2 * (m : ℝ) - 1 := by
        rw [Nat.cast_sub (by omega)]; push_cast; ring
      rw [hcast]; push_cast; linarith
    have hq_gt : max t 0 < (q : ℝ) := by
      have h1 : 1 - max t 0 > 0 := by linarith
      have hm1 : (1 : ℝ) ≤ m := by exact_mod_cast (le_max_right k 1)
      have hmk : (k : ℝ) ≤ m := by exact_mod_cast (le_max_left k 1)
      have : (q : ℝ) = 1 - 1 / (2 * (m : ℝ)) := by
        have hcast : ((2 * m - 1 : ℕ) : ℝ) = 2 * (m : ℝ) - 1 := by
          rw [Nat.cast_sub (by omega)]; push_cast; ring
        have : (q : ℝ) = ((2 * m - 1 : ℕ) : ℝ) / (2 * m : ℕ) := by push_cast [q]; rfl
        rw [this, hcast]; push_cast; field_simp
      rw [this]
      have h2 : 1 / (2 * (m : ℝ)) < 1 - max t 0 := by
        rw [div_lt_iff₀ (by positivity)]
        have hk' := (div_lt_iff₀ h1).mp hk
        nlinarith
      linarith
    have hf : Fits 1 (fun _ ↦ ∅) := fun j ↦ by simpa only [Finset.card_empty] using cap_pos 1 j
    obtain ⟨z, hzh, _, hzm⟩ := ChenDcpo.realize n hq_pos hq_lt1 le_rfl hf
    refine ⟨z, hn ⟨lt_of_le_of_lt (le_max_left _ _) (hzh ▸ hq_gt),
      fun j hj ↦ by simp only [hzm j hj, Finset.empty_subset]⟩, m, by omega, ?_⟩
    rw [hzh]; push_cast [q]; rfl
  · intro U hU ⟨x, hx⟩
    obtain ⟨t, ht, n, hn⟩ := hU x hx
    have hlt : max t 0 < 1 := max_lt (ht.trans x.val.high) zero_lt_one
    obtain ⟨k, hk⟩ := exists_nat_gt (1 / (1 - max t 0))
    let m : ℕ := max k 1
    let q : ℚ := (2 * m : ℕ) / (2 * m + 1 : ℕ)
    have hq_pos : 0 < (q : ℝ) := by
      have : (q : ℝ) = (2 * m : ℕ) / (2 * m + 1 : ℕ) := by push_cast [q]; rfl
      rw [this]
      exact div_pos (by exact_mod_cast (show 0 < 2 * m by omega))
        (by exact_mod_cast (show 0 < 2 * m + 1 by omega))
    have hq_lt1 : (q : ℝ) < 1 := by
      have : (q : ℝ) = (2 * m : ℕ) / (2 * m + 1 : ℕ) := by push_cast [q]; rfl
      rw [this, div_lt_one (by positivity)]; push_cast; linarith
    have hq_gt : max t 0 < (q : ℝ) := by
      have h1 : 1 - max t 0 > 0 := by linarith
      have hm1 : (1 : ℝ) ≤ m := by exact_mod_cast (le_max_right k 1)
      have hmk : (k : ℝ) ≤ m := by exact_mod_cast (le_max_left k 1)
      have : (q : ℝ) = 1 - 1 / (2 * (m : ℝ) + 1) := by
        have : (q : ℝ) = (2 * m : ℕ) / (2 * m + 1 : ℕ) := by push_cast [q]; rfl
        rw [this]; push_cast; field_simp; ring
      rw [this]
      have h2 : 1 / (2 * (m : ℝ) + 1) < 1 - max t 0 := by
        rw [div_lt_iff₀ (by positivity)]
        have hk' := (div_lt_iff₀ h1).mp hk
        nlinarith
      linarith
    have hf : Fits 1 (fun _ ↦ ∅) := fun j ↦ by simpa only [Finset.card_empty] using cap_pos 1 j
    obtain ⟨z, hzh, _, hzm⟩ := ChenDcpo.realize n hq_pos hq_lt1 le_rfl hf
    refine ⟨z, hn ⟨lt_of_le_of_lt (le_max_left _ _) (hzh ▸ hq_gt),
      fun j hj ↦ by simp only [hzm j hj, Finset.empty_subset]⟩, ?_⟩
    rintro ⟨r, hrpos, hreq⟩
    have heq : ((2 * r - 1 : ℕ) : ℝ) / (2 * r : ℕ) = (2 * m : ℕ) / (2 * m + 1 : ℕ) := by
      rw [← hreq, hzh]; push_cast [q]; rfl
    have hcross : ((2 * r - 1 : ℕ) : ℝ) * (2 * m + 1 : ℕ) = (2 * m : ℕ) * (2 * r : ℕ) := by
      have h1 : ((2 * r : ℕ) : ℝ) ≠ 0 := by exact_mod_cast (show 2 * r ≠ 0 by omega)
      have h2 : ((2 * m + 1 : ℕ) : ℝ) ≠ 0 := by exact_mod_cast (show 2 * m + 1 ≠ 0 by omega)
      exact (div_eq_div_iff h1 h2).mp heq
    have hnat : (2 * r - 1) * (2 * m + 1) = (2 * m) * (2 * r) := by exact_mod_cast hcross
    have h1 : (2 * r - 1) % 2 = 1 := by omega
    have h2 : (2 * m + 1) % 2 = 1 := by omega
    have h3 : (2 * m) % 2 = 0 := by omega
    have hodd : ((2 * r - 1) * (2 * m + 1)) % 2 = 1 := by
      rw [Nat.mul_mod, h1, h2]
    have heven : ((2 * m) * (2 * r)) % 2 = 0 := by
      rw [Nat.mul_mod, h3]; simp only [Nat.mul_mod_right, mul_zero, Nat.zero_mod]
    omega
  · intro hsub
    have hf : Fits 1 (fun _ ↦ ∅) := fun j ↦ by simpa only [Finset.card_empty] using cap_pos 1 j
    obtain ⟨z1, hz1, _, _⟩ :=
      ChenDcpo.realize 0 (t := (1 / 2 : ℚ)) (by norm_num) (by norm_num) le_rfl hf
    obtain ⟨z2, hz2, _, _⟩ :=
      ChenDcpo.realize 0 (t := (3 / 4 : ℚ)) (by norm_num) (by norm_num) le_rfl hf
    have heq := hsub ⟨1, by omega, by rw [hz1]; norm_num⟩ ⟨2, by omega, by rw [hz2]; norm_num⟩
    have := congrArg (fun z : ChenDcpo ↦ z.val.h) heq
    rw [hz1, hz2] at this
    norm_num at this
  · intro hsub
    have hf : Fits 1 (fun _ ↦ ∅) := fun j ↦ by simpa only [Finset.card_empty] using cap_pos 1 j
    obtain ⟨z1, hz1, _, _⟩ :=
      ChenDcpo.realize 0 (t := (2 / 3 : ℚ)) (by norm_num) (by norm_num) le_rfl hf
    obtain ⟨z2, hz2, _, _⟩ :=
      ChenDcpo.realize 0 (t := (4 / 5 : ℚ)) (by norm_num) (by norm_num) le_rfl hf
    have h1 : z1 ∈ Sᶜ := by
      rintro ⟨r, hr, hreq⟩
      have heq : ((2 * r - 1 : ℕ) : ℝ) / (2 * r : ℕ) = (2 : ℕ) / (3 : ℕ) := by
        rw [← hreq, hz1]; norm_num
      have hcross : ((2 * r - 1 : ℕ) : ℝ) * (3 : ℕ) = (2 : ℕ) * (2 * r : ℕ) :=
        (div_eq_div_iff (by exact_mod_cast (show 2 * r ≠ 0 by omega)) (by norm_num)).mp heq
      have hnat : (2 * r - 1) * 3 = 2 * (2 * r) := by exact_mod_cast hcross
      omega
    have h2 : z2 ∈ Sᶜ := by
      rintro ⟨r, hr, hreq⟩
      have heq : ((2 * r - 1 : ℕ) : ℝ) / (2 * r : ℕ) = (4 : ℕ) / (5 : ℕ) := by
        rw [← hreq, hz2]; norm_num
      have hcross : ((2 * r - 1 : ℕ) : ℝ) * (5 : ℕ) = (4 : ℕ) * (2 * r : ℕ) :=
        (div_eq_div_iff (by exact_mod_cast (show 2 * r ≠ 0 by omega)) (by norm_num)).mp heq
      have hnat : (2 * r - 1) * 5 = 4 * (2 * r) := by exact_mod_cast hcross
      omega
    have heq := hsub h1 h2
    have := congrArg (fun z : ChenDcpo ↦ z.val.h) heq
    rw [hz1, hz2] at this
    norm_num at this

end ChenDcpo

/-! ### Shared helper for connected linear orders of cardinality `> 𝔠` -/

/-- A connected, densely ordered linear order with the order topology and cardinality strictly
greater than `𝔠` has no countable dispersion set. -/
private theorem not_hasCountableDispersionSet_of_linearOrder_card_gt_continuum
    {L : Type*} [ConditionallyCompleteLinearOrder L] [TopologicalSpace L] [OrderTopology L]
    [DenselyOrdered L] (hcard : ¬(#L ≤ 𝔠)) :
    ¬HasCountableDispersionSet L := by
  intro ⟨D, hDc, hDt⟩
  have hdense : ∀ x y : L, x < y → ∃ d ∈ D, x < d ∧ d < y := by
    intro x y hxy
    by_contra hno
    push Not at hno
    have hsub : Ioo x y ⊆ Dᶜ := fun z ⟨hxz, hzy⟩ hzD ↦ (hno z hzD hxz).not_gt hzy
    have hconn : IsPreconnected (Ioo x y) := isPreconnected_Ioo
    have hss : (Ioo x y).Subsingleton := hDt (Ioo x y) hsub hconn
    obtain ⟨m₁, hxm₁, hm₁y⟩ := exists_between hxy
    obtain ⟨m₂, hxm₂, hm₂m₁⟩ := exists_between hxm₁
    exact hm₂m₁.ne (hss ⟨hxm₂, hm₂m₁.trans hm₁y⟩ ⟨hxm₁, hm₁y⟩)
  have hinj : Function.Injective (fun x : L ↦ {d : D | d.val < x}) := by
    intro x y h
    rcases lt_trichotomy x y with hxy | rfl | hyx
    · obtain ⟨d, hdD, hxd, hdy⟩ := hdense x y hxy
      have hmem : (⟨d, hdD⟩ : D) ∈ {d : D | d.val < x} := by
        have h' := Set.ext_iff.mp h ⟨d, hdD⟩
        exact h'.mpr hdy
      exact absurd hmem hxd.not_gt
    · rfl
    · obtain ⟨d, hdD, hyd, hdx⟩ := hdense y x hyx
      have hmem : (⟨d, hdD⟩ : D) ∈ {d : D | d.val < y} := by
        have h' := Set.ext_iff.mp h ⟨d, hdD⟩
        exact h'.mp hdx
      exact absurd hmem hyd.not_gt
  apply hcard
  calc #L ≤ #(Set D) := Cardinal.mk_le_of_injective hinj
    _ = 2 ^ #D := Cardinal.mk_set
    _ ≤ 2 ^ ℵ₀ := Cardinal.power_le_power_left (by norm_num)
        (Cardinal.le_aleph0_iff_set_countable.mpr hDc)
    _ = 𝔠 := Cardinal.two_power_aleph0

/-! ### 6. Closed long ray of length `𝔠⁺` (`ClosedLongRayCPlus.Space`) -/

section ClosedLongRayCPlus

open TopologyByExample.ClosedLongRayCPlus Prod.Lex

/-- The closed long ray of length `𝔠⁺` has cardinality at most `2 ^ 𝔠`. -/
theorem closedLongRayCPlus_card_le : #ClosedLongRayCPlus.Space ≤ 2 ^ 𝔠 := by
  have hcplus : #ClosedOrdinalCPlus.CPlus ≤ 2 ^ 𝔠 := by
    calc #ClosedOrdinalCPlus.CPlus ≤ #(Set ℝ) := Cardinal.mk_subtype_le _
      _ = 2 ^ #ℝ := Cardinal.mk_set
      _ = 2 ^ 𝔠 := by rw [Cardinal.mk_real]
  have hico : #(Ico (0 : ℝ) 1) ≤ 2 ^ 𝔠 := by
    calc #(Ico (0 : ℝ) 1) ≤ #ℝ := Cardinal.mk_subtype_le _
      _ = 𝔠 := Cardinal.mk_real
      _ ≤ 2 ^ 𝔠 := (Cardinal.cantor 𝔠).le
  have hlr : #LongRayCPlus ≤ 2 ^ 𝔠 := by
    calc #LongRayCPlus = #(ClosedOrdinalCPlus.CPlus × Ico (0 : ℝ) 1) :=
          Cardinal.mk_congr toLex.symm
      _ = #ClosedOrdinalCPlus.CPlus * #(Ico (0 : ℝ) 1) := by
          rw [Cardinal.mk_prod]; simp only [Cardinal.lift_uzero]
      _ ≤ (2 ^ 𝔠) * (2 ^ 𝔠) := mul_le_mul' hcplus hico
      _ = 2 ^ 𝔠 := Cardinal.mul_eq_self (Cardinal.aleph0_le_continuum.trans (Cardinal.cantor 𝔠).le)
  have hwt : #ClosedLongRayCPlus.Space = #LongRayCPlus + 1 := Cardinal.mk_option
  rw [hwt]
  calc #LongRayCPlus + 1 ≤ 2 ^ 𝔠 + 1 := add_le_add_left hlr 1
    _ = 2 ^ 𝔠 := Cardinal.add_one_eq (Cardinal.aleph0_le_continuum.trans (Cardinal.cantor 𝔠).le)

/-- No point below `⊤` in `ClosedLongRayCPlus.Space` can be joined by a continuous path to `⊤`. -/
private theorem closedLongRayCPlus_not_joined_top (p : LongRayCPlus) :
    ¬Joined ((p : LongRayCPlus) : ClosedLongRayCPlus.Space) ⊤ := by
  rintro ⟨γ⟩
  let S : Set unitInterval := {t | γ t = ⊤}
  have hScl : IsClosed S := isClosed_singleton.preimage γ.continuous
  have hSne : S.Nonempty := ⟨1, γ.target⟩
  have hSbd : BddBelow S := ⟨0, fun t _ ↦ t.property.1⟩
  let t₀ : unitInterval := sInf S
  have ht₀S : t₀ ∈ S := hScl.csInf_mem hSne hSbd
  have ht₀_pos : (0 : ℝ) < t₀.val := by
    by_contra hle
    have h0 : t₀ = 0 := Subtype.ext (le_antisymm (le_of_not_gt hle) t₀.property.1)
    have hγ0 : γ 0 = ⊤ := h0 ▸ ht₀S
    rw [γ.source] at hγ0
    exact WithTop.coe_ne_top hγ0
  let seq : ℕ → unitInterval := fun n ↦
    ⟨t₀.val * (1 - 1 / ((n : ℝ) + 2)), by
      have h1 : (0 : ℝ) < 1 - 1 / ((n : ℝ) + 2) := by
        rw [sub_pos, div_lt_one (by positivity)]; linarith
      nlinarith,
      by
      have h1 : 1 - 1 / ((n : ℝ) + 2) ≤ 1 := by
        linarith [show (0 : ℝ) < 1 / ((n : ℝ) + 2) by positivity]
      nlinarith [t₀.property.2]⟩
  have hseq_lt : ∀ n, seq n < t₀ := fun n ↦ by
    change t₀.val * (1 - 1 / ((n : ℝ) + 2)) < t₀.val
    have : (0 : ℝ) < 1 / ((n : ℝ) + 2) := by positivity
    nlinarith
  have hseq_ne : ∀ n, γ (seq n) ≠ ⊤ := fun n h ↦
    (hseq_lt n).not_ge (csInf_le hSbd h)
  have hseq_tendsto : Tendsto seq atTop (𝓝 t₀) := by
    rw [tendsto_subtype_rng]
    have h1 : Tendsto (fun n : ℕ ↦ (1 : ℝ) / ((n : ℝ) + 2)) atTop (𝓝 0) :=
      tendsto_const_nhds.div_atTop (tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds)
    have h2 : Tendsto (fun n : ℕ ↦ t₀.val * (1 - 1 / ((n : ℝ) + 2))) atTop (𝓝 (t₀.val * (1 - 0))) :=
      tendsto_const_nhds.mul (tendsto_const_nhds.sub h1)
    have h3 : t₀.val * (1 - 0) = t₀.val := by ring
    rw [h3] at h2
    exact h2
  have hγ_tendsto : Tendsto (fun n ↦ γ (seq n)) atTop (𝓝 ⊤) := by
    have h := (γ.continuous.tendsto t₀).comp hseq_tendsto
    have ht₀' : γ t₀ = ⊤ := ht₀S
    rw [ht₀'] at h
    exact h
  let A : Set LongRayCPlus := {q | ∃ n : ℕ, (q : ClosedLongRayCPlus.Space) = γ (seq n)}
  have hAc : A.Countable := by
    have hsub : A ⊆ (WithTop.some : LongRayCPlus → ClosedLongRayCPlus.Space) ⁻¹'
        range (fun n ↦ γ (seq n)) := fun q ⟨n, hn⟩ ↦ ⟨n, hn.symm⟩
    exact ((countable_range _).preimage WithTop.coe_injective).mono hsub
  obtain ⟨b, hb⟩ := LongRayCPlus.bddAbove_of_countable hAc
  obtain ⟨n, hn⟩ := (hγ_tendsto.eventually (isOpen_Ioi.mem_nhds (WithTop.coe_lt_top b))).exists
  cases hγn : γ (seq n) with
  | top => exact hseq_ne n hγn
  | coe q =>
    rw [hγn] at hn
    have hqb : q ≤ b := hb ⟨n, hγn.symm⟩
    exact hqb.not_gt (WithTop.coe_lt_coe.mp hn)

/-- The closed long ray of length `𝔠⁺` is not path connected. -/
theorem closedLongRayCPlus_not_pathPreconnectedSpace :
    ¬PathPreconnectedSpace ClosedLongRayCPlus.Space := fun h ↦
  closedLongRayCPlus_not_joined_top ⊥ (h.joined _ _)

/-- The closed long ray of length `𝔠⁺` is not locally path connected. -/
theorem closedLongRayCPlus_not_locallyPathConnectedSpace :
    ¬LocallyPathConnectedSpace ClosedLongRayCPlus.Space := by
  intro h
  obtain ⟨U, ⟨hUmem, hUpc⟩, _⟩ :=
    (h.path_connected_basis (⊤ : ClosedLongRayCPlus.Space)).mem_iff.mp univ_mem
  obtain ⟨V, hVU, hVo, htopV⟩ := mem_nhds_iff.mp hUmem
  have hne : (V \ {⊤}).Nonempty := by
    by_contra hemp
    rw [Set.not_nonempty_iff_eq_empty] at hemp
    have hVeq : V = {⊤} := Subset.antisymm (fun x hx ↦ by
      by_contra hxt; exact Set.eq_empty_iff_forall_notMem.mp hemp x ⟨hx, hxt⟩)
      (singleton_subset_iff.mpr htopV)
    have hopen_top : IsOpen ({⊤} : Set ClosedLongRayCPlus.Space) := hVeq ▸ hVo
    have hcl_top : IsClosed ({⊤} : Set ClosedLongRayCPlus.Space) := isClosed_singleton
    have hclopen : ({⊤} : Set ClosedLongRayCPlus.Space) = ∅ ∨
        ({⊤} : Set ClosedLongRayCPlus.Space) = univ :=
      isClopen_iff.mp ⟨hcl_top, hopen_top⟩
    rcases hclopen with h0 | hu
    · exact (Set.singleton_nonempty (⊤ : ClosedLongRayCPlus.Space)).ne_empty h0
    · have : ((⊥ : LongRayCPlus) : ClosedLongRayCPlus.Space) ∈
          ({⊤} : Set ClosedLongRayCPlus.Space) :=
        hu ▸ mem_univ _
      exact WithTop.coe_ne_top this
  obtain ⟨x, hxV, hxt⟩ := hne
  induction x using WithTop.recTopCoe with
  | top => exact hxt rfl
  | coe p =>
    exact closedLongRayCPlus_not_joined_top p (hUpc.joinedIn _ (hVU hxV) _ (hVU htopV)).joined

/-- The closed long ray of length `𝔠⁺` is not totally path disconnected. -/
theorem closedLongRayCPlus_not_totallyPathDisconnectedSpace :
    ¬TotallyPathDisconnectedSpace ClosedLongRayCPlus.Space := by
  intro h
  let f : unitInterval → ClosedLongRayCPlus.Space := fun t ↦
    ((toLex ((⊥ : ClosedOrdinalCPlus.CPlus),
      ⟨t.val / 2, by linarith [t.property.1], by linarith [t.property.2]⟩) : LongRayCPlus) :
      ClosedLongRayCPlus.Space)
  have hf_cont : Continuous f := by
    rw [OrderTopology.topology_eq_generate_intervals (α := ClosedLongRayCPlus.Space),
      continuous_generateFrom_iff]
    rintro _ ⟨a, rfl | rfl⟩
    · induction a using WithTop.recTopCoe with
      | top =>
        have : f ⁻¹' Ioi ⊤ = ∅ := by ext t; simp only [isMax_iff_eq_top, IsMax.Ioi_eq,
            preimage_empty, mem_empty_iff_false]
        rw [this]; exact isOpen_empty
      | coe p =>
        obtain ⟨⟨α, r⟩, rfl⟩ := toLex.surjective p
        by_cases hα : α = ⊥
        · subst hα
          have : f ⁻¹' Ioi ((toLex (⊥, r) : LongRayCPlus) : ClosedLongRayCPlus.Space) =
              {t : unitInterval | (r : ℝ) < t.val / 2} := by
            ext t
            simp only [mem_preimage, mem_Ioi, Set.mem_ofPred_eq, f, WithTop.coe_lt_coe,
              toLex_lt_toLex, lt_irrefl, false_or, true_and]
            rfl
          rw [this]
          exact isOpen_lt continuous_const (continuous_subtypeVal.div_const 2)
        · have : f ⁻¹' Ioi ((toLex (α, r) : LongRayCPlus) : ClosedLongRayCPlus.Space) = ∅ := by
            ext t
            simp only [mem_preimage, mem_Ioi, mem_empty_iff_false, iff_false, f, WithTop.coe_lt_coe,
              toLex_lt_toLex]
            rintro (hlt | ⟨heq, _⟩)
            · exact hlt.not_ge bot_le
            · exact hα heq
          rw [this]; exact isOpen_empty
    · induction a using WithTop.recTopCoe with
      | top =>
        have : f ⁻¹' Iio ⊤ = univ := by ext t; simp only [mem_preimage, mem_Iio,
            WithTop.coe_lt_top, mem_univ, f]
        rw [this]; exact isOpen_univ
      | coe p =>
        obtain ⟨⟨α, r⟩, rfl⟩ := toLex.surjective p
        by_cases hα : α = ⊥
        · subst hα
          have : f ⁻¹' Iio ((toLex (⊥, r) : LongRayCPlus) : ClosedLongRayCPlus.Space) =
              {t : unitInterval | t.val / 2 < (r : ℝ)} := by
            ext t
            simp only [mem_preimage, mem_Iio, Set.mem_ofPred_eq, f, WithTop.coe_lt_coe,
              toLex_lt_toLex, lt_irrefl, false_or, true_and]
            rfl
          rw [this]
          exact isOpen_lt (continuous_subtypeVal.div_const 2) continuous_const
        · have hbot : ⊥ < α := bot_lt_iff_ne_bot.mpr hα
          have : f ⁻¹' Iio ((toLex (α, r) : LongRayCPlus) : ClosedLongRayCPlus.Space) = univ := by
            ext t
            simp only [mem_preimage, mem_Iio, mem_univ, iff_true, f, WithTop.coe_lt_coe,
              toLex_lt_toLex]
            exact Or.inl hbot
          rw [this]; exact isOpen_univ
  have hjoined : Joined (f 0) (f 1) := ⟨⟨⟨f, hf_cont⟩, rfl, rfl⟩⟩
  have heq := h.eq_of_joined (f 0) (f 1) hjoined
  have hval : (0 : ℝ) / 2 = 1 / 2 := by
    have := congrArg (fun x : LongRayCPlus ↦ ((ofLex x).2 : ℝ)) (WithTop.coe_injective heq)
    simp only [Icc.coe_zero, zero_div, Ico.mk_zero, ofLex_toLex, Ico.coe_zero, Icc.coe_one,
        one_div, zero_eq_inv, OfNat.zero_ne_ofNat] at this
  norm_num at hval

/-- The closed long ray of length `𝔠⁺` has no countable dispersion set. -/
theorem closedLongRayCPlus_not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet ClosedLongRayCPlus.Space :=
  not_hasCountableDispersionSet_of_linearOrder_card_gt_continuum
    ClosedLongRayCPlus.not_cardinalityAtMostContinuum

end ClosedLongRayCPlus

/-! ### 7. Connected jump-quotient of `{0, 1}^κ` (`ConnectedLexicographicCubeKappa.Space`) -/

section ConnectedLexicographicCubeKappa

open TopologyByExample.LexicographicCubeKappa TopologyByExample.ConnectedLexicographicCubeKappa

/-- The connected jump-quotient of `{0, 1}^κ` is totally path disconnected. -/
theorem connectedLexicographicCubeKappa_totallyPathDisconnectedSpace :
    TotallyPathDisconnectedSpace ConnectedLexicographicCubeKappa.Space where
  eq_of_joined {a b} hab := by
    by_contra hne
    wlog hlt : a < b generalizing a b
    · exact this hab.symm (Ne.symm hne) ((lt_or_gt_of_ne hne).resolve_left hlt)
    obtain ⟨γ⟩ := hab
    have hIcc : Icc a b ⊆ range γ := by
      have hconn : IsPreconnected (range γ) := by
        rw [← image_univ]
        exact isPreconnected_univ.image γ γ.continuous.continuousOn
      exact hconn.Icc_subset ⟨0, γ.source⟩ ⟨1, γ.target⟩
    have hcard_Icc : #(Icc a b) ≤ 𝔠 := by
      calc #(Icc a b) ≤ #(range γ) := Cardinal.mk_le_mk_of_subset hIcc
        _ ≤ #unitInterval := Cardinal.mk_range_le
        _ ≤ #ℝ := Cardinal.mk_subtype_le _
        _ = 𝔠 := Cardinal.mk_real
    -- Find `f < g` in `{0, 1}^κ` projecting to `a` and `b` with nonempty open interval `Ioo f g`.
    let f := repMax a
    let g := repMin b
    have hpf : proj f = a := (repMin_mem_and_repMax_mem a).2.1
    have hpg : proj g = b := (repMin_mem_and_repMax_mem b).1
    have hfg : f < g := by
      rcases lt_trichotomy f g with h | heq | hgf
      · exact h
      · exact (hlt.ne (hpf.symm.trans (heq ▸ hpg))).elim
      · exact (hlt.not_ge (hpf ▸ hpg ▸ monotone_proj hgf.le)).elim
    have hIoo_ne : (Ioo f g).Nonempty := by
      by_contra hemp
      rw [Set.not_nonempty_iff_eq_empty] at hemp
      have hrel : jumpRel f g := Or.inr (Or.inl ⟨hfg, hemp⟩)
      exact hlt.ne (hpf.symm.trans ((Quotient.sound hrel).trans hpg))
    obtain ⟨m, hfm, hmg⟩ := hIoo_ne
    -- Let `α` be the first index where `f` and `m` differ, `β` where `m` and `g` differ.
    obtain ⟨α, hα_agree, hfα, hmα⟩ := hfm
    obtain ⟨β, hβ_agree, hmβ, hgβ⟩ := hmg
    let γ₀ : KappaIdx := max α β
    -- Every `h : {i : KappaIdx // γ₀ < i} → Bool` gives a point `ext h` in `Ioo f g`
    -- by agreeing with `m` on `≤ γ₀` and using `h` on `> γ₀`.
    let extFun : ({i : KappaIdx // γ₀ < i} → Bool) → LexicographicCubeKappa.Space := fun h ↦
      ⟨fun i ↦ if hi : γ₀ < i then h ⟨i, hi⟩ else m.val i⟩
    have hext_inj : Function.Injective extFun := by
      intro h₁ h₂ heq
      funext ⟨i, hi⟩
      have := congrArg (fun x : LexicographicCubeKappa.Space ↦ x.val i) heq
      simpa [extFun, hi] using this
    have hext_mem : ∀ h, proj (extFun h) ∈ Icc a b := by
      intro h
      have hf_lt : f < extFun h := by
        refine ⟨α, fun j hj ↦ ?_, hfα, ?_⟩
        · have hj' : ¬γ₀ < j := not_lt_of_ge (hj.le.trans (le_max_left α β))
          simp only [extFun, hj', ↓reduceDIte]
          exact hα_agree j hj
        · have hα' : ¬γ₀ < α := not_lt_of_ge (le_max_left α β)
          simp only [extFun, hα', ↓reduceDIte]
          exact hmα
      have hg_lt : extFun h < g := by
        refine ⟨β, fun j hj ↦ ?_, ?_, hgβ⟩
        · have hj' : ¬γ₀ < j := not_lt_of_ge (hj.le.trans (le_max_right α β))
          simp only [extFun, hj', ↓reduceDIte]
          exact hβ_agree j hj
        · have hβ' : ¬γ₀ < β := not_lt_of_ge (le_max_right α β)
          simp only [extFun, hβ', ↓reduceDIte]
          exact hmβ
      exact ⟨hpf ▸ monotone_proj hf_lt.le, hpg ▸ monotone_proj hg_lt.le⟩
    -- Since `proj` is at most 2-to-1, `#({i // γ₀ < i} → Bool) ≤ 2 * #(Icc a b) ≤ 𝔠`.
    have htail_le : #({i : KappaIdx // γ₀ < i} → Bool) ≤ 𝔠 := by
      classical
      let ψ : ({i : KappaIdx // γ₀ < i} → Bool) → Icc a b × Bool := fun h ↦
        (⟨proj (extFun h), hext_mem h⟩, decide (extFun h = repMin (proj (extFun h))))
      have hψ_inj : Function.Injective ψ := by
        intro h₁ h₂ heq
        apply hext_inj
        have hq : proj (extFun h₁) = proj (extFun h₂) := congrArg (fun p ↦ p.1.val) heq
        have hb : decide (extFun h₁ = repMin (proj (extFun h₁))) =
            decide (extFun h₂ = repMin (proj (extFun h₂))) := congrArg Prod.snd heq
        rcases (repMin_mem_and_repMax_mem (proj (extFun h₁))).2.2 (extFun h₁) rfl with h1 | h1 <;>
          rcases (repMin_mem_and_repMax_mem (proj (extFun h₁))).2.2 (extFun h₂) hq.symm with h2 | h2
        · exact h1.trans h2.symm
        · have hbt : decide (extFun h₂ = repMin (proj (extFun h₂))) = true :=
            hb.symm.trans (decide_eq_true h1)
          exact h1.trans (hq ▸ (of_decide_eq_true hbt).symm)
        · have h2' : extFun h₂ = repMin (proj (extFun h₂)) := hq ▸ h2
          have hbt : decide (extFun h₁ = repMin (proj (extFun h₁))) = true :=
            hb.trans (decide_eq_true h2')
          exact (of_decide_eq_true hbt).trans (hq ▸ h2'.symm)
        · exact h1.trans h2.symm
      calc #({i : KappaIdx // γ₀ < i} → Bool) ≤ #(Icc a b × Bool) :=
            Cardinal.mk_le_of_injective hψ_inj
        _ = #(Icc a b) * 2 := by
            rw [Cardinal.mk_prod, Cardinal.mk_bool]; simp only [Cardinal.lift_uzero]
        _ ≤ 𝔠 * 𝔠 := mul_le_mul' hcard_Icc (by
            exact (by norm_num : (2 : Cardinal) ≤ ℵ₀).trans Cardinal.aleph0_le_continuum)
        _ = 𝔠 := Cardinal.mul_eq_self Cardinal.aleph0_le_continuum
    -- On the other hand, `Iic γ₀` has cardinality `< kappa`, so `#({i // i ≤ γ₀} → Bool) ≤ 𝔠`.
    have hhead_lt : #{i : KappaIdx // i ≤ γ₀} < kappa := by
      have hio : #{i : KappaIdx // i < γ₀} < kappa := by
        have hinj : Function.Injective
            (fun i : {i : KappaIdx // i < γ₀} ↦ (⟨i.val.val, i.property⟩ :
              {y : ℝ // WellOrderingRel y γ₀.val})) := fun a b h ↦
          Subtype.ext (Subtype.ext
            (congrArg (fun p : {y : ℝ // WellOrderingRel y γ₀.val} ↦ p.val) h))
        exact (Cardinal.mk_le_of_injective hinj).trans_lt γ₀.property
      have hsplit : #{i : KappaIdx // i ≤ γ₀} ≤ #{i : KappaIdx // i < γ₀} + 1 := by
        let e : {i : KappaIdx // i ≤ γ₀} → Option {i : KappaIdx // i < γ₀} := fun i ↦
          if h : i.val < γ₀ then some ⟨i.val, h⟩ else none
        have he_inj : Function.Injective e := by
          intro x y h
          by_cases hx : x.val < γ₀ <;> by_cases hy : y.val < γ₀
          · simp only [e, hx, hy, ↓reduceDIte, Option.some.injEq, Subtype.mk.injEq] at h
            exact Subtype.ext h
          · simp only [hx, ↓reduceDIte, hy, reduceCtorEq, e] at h
          · simp only [hx, ↓reduceDIte, hy, reduceCtorEq, e] at h
          · exact Subtype.ext ((le_antisymm x.property (le_of_not_gt hx)).trans
              (le_antisymm y.property (le_of_not_gt hy)).symm)
        calc #{i : KappaIdx // i ≤ γ₀} ≤ #(Option {i : KappaIdx // i < γ₀}) :=
              Cardinal.mk_le_of_injective he_inj
          _ = #{i : KappaIdx // i < γ₀} + 1 := Cardinal.mk_option
      have hinf_kappa : ℵ₀ < kappa := by
        by_contra hle
        have hle' : kappa ≤ ℵ₀ := le_of_not_gt hle
        have hpow : (2 : Cardinal) ^ kappa ≤ 𝔠 := by
          calc (2 : Cardinal) ^ kappa ≤ 2 ^ ℵ₀ := Cardinal.power_le_power_left (by norm_num) hle'
            _ = 𝔠 := Cardinal.two_power_aleph0
        exact continuum_lt_two_pow_kappa.not_ge hpow
      exact hsplit.trans_lt
        (Cardinal.add_lt_of_lt hinf_kappa.le hio (Cardinal.one_lt_aleph0.trans hinf_kappa))
    have hhead_pow : #({i : KappaIdx // i ≤ γ₀} → Bool) ≤ 𝔠 := by
      have hpow : (2 : Cardinal) ^ #{i : KappaIdx // i ≤ γ₀} ≤ 𝔠 := by
        by_contra hgt
        have hmem : #{i : KappaIdx // i ≤ γ₀} ∈ {c : Cardinal.{0} | 𝔠 < 2 ^ c} := lt_of_not_ge hgt
        exact hhead_lt.not_ge (csInf_le' hmem)
      rw [Cardinal.mk_arrow, Cardinal.mk_bool]
      simp only [Cardinal.lift_uzero]
      exact hpow
    -- Combine head and tail to contradict `#LexicographicCubeKappa.Space > 𝔠`.
    have hall : #LexicographicCubeKappa.Space ≤ 𝔠 := by
      let splitFun : LexicographicCubeKappa.Space →
          ({i : KappaIdx // i ≤ γ₀} → Bool) × ({i : KappaIdx // γ₀ < i} → Bool) :=
        fun x ↦ (fun i ↦ x.val i.val, fun i ↦ x.val i.val)
      have hsplit_inj : Function.Injective splitFun := by
        intro x y h
        ext i
        by_cases hi : i ≤ γ₀
        · exact congrFun (congrArg Prod.fst h) ⟨i, hi⟩
        · exact congrFun (congrArg Prod.snd h) ⟨i, lt_of_not_ge hi⟩
      calc #LexicographicCubeKappa.Space
          ≤ #(({i : KappaIdx // i ≤ γ₀} → Bool) × ({i : KappaIdx // γ₀ < i} → Bool)) :=
            Cardinal.mk_le_of_injective hsplit_inj
        _ = #({i : KappaIdx // i ≤ γ₀} → Bool) * #({i : KappaIdx // γ₀ < i} → Bool) := by
            rw [Cardinal.mk_prod]; simp only [Cardinal.lift_uzero]
        _ ≤ 𝔠 * 𝔠 := mul_le_mul' hhead_pow htail_le
        _ = 𝔠 := Cardinal.mul_eq_self Cardinal.aleph0_le_continuum
    exact LexicographicCubeKappa.not_cardinalityAtMostContinuum hall

/-- The connected jump-quotient of `{0, 1}^κ` has no countable dispersion set. -/
theorem connectedLexicographicCubeKappa_not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet ConnectedLexicographicCubeKappa.Space :=
  not_hasCountableDispersionSet_of_linearOrder_card_gt_continuum
    ConnectedLexicographicCubeKappa.not_cardinalityAtMostContinuum

end ConnectedLexicographicCubeKappa

/-! ### Shared helpers for Hewitt condensed spaces -/

/-- A closed set with empty interior is nowhere dense. -/
private theorem isNowhereDense_of_closed_interior_empty {X : Type*} [TopologicalSpace X]
    {s : Set X} (hs : IsClosed s) (hi : interior s = ∅) : IsNowhereDense s := by
  rw [IsNowhereDense, hs.closure_eq, hi]

/-- A separable space with an uncountable closed discrete subset is not metacompact. -/
private theorem not_metacompact_of_separable_closed_discrete_uncountable
    {X : Type*} [TopologicalSpace X] [SeparableSpace X] {A : Set X}
    (hAc : IsClosed A) (hAd : DiscreteTopology A) (hAu : ¬A.Countable) :
    ¬MetacompactSpace X := by
  intro hm
  obtain ⟨D, hDc, hDd⟩ := TopologicalSpace.exists_countable_dense X
  have hopen_pt : ∀ a : A, ∃ U : Set X, IsOpen U ∧ a.val ∈ U ∧ U ∩ A = {a.val} := by
    intro a
    have hsing : IsOpen ({a} : Set A) := isOpen_discrete _
    obtain ⟨U, hUo, hUA⟩ := isOpen_induced_iff.mp hsing
    refine ⟨U, hUo, ?_, ?_⟩
    · have hmem : a ∈ (Subtype.val : A → X) ⁻¹' U := by rw [hUA]; exact mem_singleton a
      exact hmem
    · ext x
      simp only [mem_inter_iff, mem_singleton_iff]
      constructor
      · rintro ⟨hxU, hxA⟩
        have : (⟨x, hxA⟩ : A) ∈ (Subtype.val : A → X) ⁻¹' U := hxU
        rw [hUA, mem_singleton_iff] at this
        exact congrArg Subtype.val this
      · rintro rfl
        have hmem : a ∈ (Subtype.val : A → X) ⁻¹' U := by rw [hUA]; exact mem_singleton a
        exact ⟨hmem, a.property⟩
  choose U hUo haU hUA using hopen_pt
  let cov : Set (Set X) := insert Aᶜ (range U)
  have hcov_open : ∀ u ∈ cov, IsOpen u := by
    rintro u (rfl | ⟨a, rfl⟩)
    · exact hAc.isOpen_compl
    · exact hUo a
  have hcov_univ : ⋃₀ cov = univ := by
    ext x
    simp only [mem_sUnion, mem_univ, iff_true]
    by_cases hxA : x ∈ A
    · exact ⟨U ⟨x, hxA⟩, Or.inr (mem_range_self _), haU ⟨x, hxA⟩⟩
    · exact ⟨Aᶜ, Or.inl rfl, hxA⟩
  obtain ⟨V, hVo, hVcov, hVpf, hVref⟩ := hm.pointFinite_refinement cov hcov_open hcov_univ
  have hpick : ∀ a : A, ∃ v : V, a.val ∈ v.val ∧ v.val ⊆ U a := by
    intro a
    obtain ⟨v, hvV, hav⟩ := mem_sUnion.mp (hVcov ▸ mem_univ a.val)
    obtain ⟨u, hu, hvu⟩ := hVref v hvV
    rcases hu with rfl | ⟨b, rfl⟩
    · exact (hvu hav a.property).elim
    · have hab : a = b := by
        have hmem : a.val ∈ U b ∩ A := ⟨hvu hav, a.property⟩
        rw [hUA b, mem_singleton_iff] at hmem
        exact Subtype.ext hmem
      subst hab
      exact ⟨⟨v, hvV⟩, hav, hvu⟩
  choose φ hφmem hφsub using hpick
  have hφ_inj : Function.Injective φ := by
    intro a b hab
    have hmem : a.val ∈ U b ∩ A := ⟨hφsub b (hab ▸ hφmem a), a.property⟩
    rw [hUA b, mem_singleton_iff] at hmem
    exact Subtype.ext hmem
  have hVne_count : {v : V | v.val.Nonempty}.Countable := by
    have hsub : {v : V | v.val.Nonempty} ⊆ ⋃ d : D, {v : V | d.val ∈ v.val} := by
      intro v hv
      obtain ⟨d, hdV, hdD⟩ := hDd.inter_open_nonempty v.val (hVo v.val v.property) hv
      exact mem_iUnion.mpr ⟨⟨d, hdD⟩, hdV⟩
    have : Countable D := hDc.to_subtype
    exact (countable_iUnion fun d : D ↦ (hVpf d.val).countable).mono hsub
  have hA_count : (univ : Set A).Countable := by
    have himg : φ '' univ ⊆ {v : V | v.val.Nonempty} := by
      rintro _ ⟨a, -, rfl⟩
      exact ⟨a.val, hφmem a⟩
    have hpre := (hVne_count.mono himg).preimage hφ_inj
    rwa [preimage_image_eq _ hφ_inj] at hpre
  exact hAu (by
    have : Countable A := countable_univ_iff.mp hA_count
    exact to_countable A)

/-- `Niemytzki` is not metacompact. -/
private theorem niemytzki_not_metacompactSpace : ¬MetacompactSpace Niemytzki := by
  have : SeparableSpace Niemytzki := Niemytzki.separableSpace
  have hAc : IsClosed Niemytzki.axis := Niemytzki.isClosed_axis
  have haxis_inj : Function.Injective Niemytzki.axisPt := fun a b h ↦ by
    have := congrArg (fun p : Niemytzki ↦ p.toPlane.1) h
    simpa only [Niemytzki.toPlane_axisPt] using this
  have hAd : DiscreteTopology Niemytzki.axis := by
    rw [discreteTopology_iff_isOpen_singleton]
    rintro ⟨p, hp⟩
    have hp_eq : p = Niemytzki.axisPt p.toPlane.1 := by
      apply Niemytzki.toPlane_injective
      rw [Niemytzki.toPlane_axisPt]
      exact Prod.ext rfl hp
    refine isOpen_induced_iff.mpr ⟨insert (Niemytzki.axisPt p.toPlane.1)
        (Niemytzki.disc p.toPlane.1 1),
      Niemytzki.isOpen_insert_disc p.toPlane.1 one_pos, ?_⟩
    ext ⟨q, hq⟩
    simp only [mem_preimage, mem_insert_iff, mem_singleton_iff, Subtype.mk.injEq]
    constructor
    · rintro (h1 | hdisc)
      · exact h1.trans hp_eq.symm
      · exact (Niemytzki.notMem_disc_of_mem_axis hq hdisc).elim
    · rintro rfl; exact Or.inl hp_eq
  have hAu : ¬Niemytzki.axis.Countable := by
    intro hc
    have hinj : Function.Injective (fun x : ℝ ↦ (⟨Niemytzki.axisPt x,
        by simp [Niemytzki.axis, Niemytzki.toPlane_axisPt]⟩ : Niemytzki.axis)) :=
      fun _ _ h ↦ haxis_inj (congrArg Subtype.val h)
    have : Countable Niemytzki.axis := hc.to_subtype
    exact not_countable (α := ℝ) (Function.Injective.countable hinj)
  exact not_metacompact_of_separable_closed_discrete_uncountable hAc hAd hAu

/-- A double-Jones corkscrew over a first-countable level space is sequential. -/
private theorem sequentialSpace_doubleJones {L : Type*} [TopologicalSpace L]
    [FirstCountableTopology L] (d : DoubleJones.Data L) :
    SequentialSpace (DoubleJones.Space d) := by
  have hraw : FirstCountableTopology (DoubleJones.Raw L) := by
    constructor
    intro x
    cases x with
    | neg =>
      refine (Filter.HasCountableBasis.isCountablyGenerated
        (p := fun _ : ℕ ↦ True)
        (s := fun n : ℕ ↦ {p : DoubleJones.Raw L | match p with
          | .neg => True
          | .pos => False
          | .layer m _ => m ≤ -(n : ℤ)})
        ⟨⟨?_⟩, to_countable _⟩)
      intro s
      rw [mem_nhds_iff]
      constructor
      · rintro ⟨U, hUs, hUo, hneg⟩
        obtain ⟨N, hN⟩ := (DoubleJones.Raw.isOpen_iff.mp hUo).2.1 hneg
        refine ⟨(max (-N) 0).toNat, trivial, fun p hp ↦ hUs ?_⟩
        cases p with
        | neg => exact hneg
        | pos => exact hp.elim
        | layer m y =>
          change m ≤ -((max (-N) 0).toNat : ℤ) at hp
          exact hN m (by omega) y
      · rintro ⟨n, -, hsub⟩
        refine ⟨_, hsub, DoubleJones.Raw.isOpen_iff.mpr ⟨fun _ ↦ isOpen_const,
          fun _ ↦ ⟨-(n : ℤ), fun _ hm _ ↦ hm⟩, fun h ↦ h.elim⟩, trivial⟩
    | pos =>
      refine (Filter.HasCountableBasis.isCountablyGenerated
        (p := fun _ : ℕ ↦ True)
        (s := fun n : ℕ ↦ {p : DoubleJones.Raw L | match p with
          | .neg => False
          | .pos => True
          | .layer m _ => (n : ℤ) ≤ m})
        ⟨⟨?_⟩, to_countable _⟩)
      intro s
      rw [mem_nhds_iff]
      constructor
      · rintro ⟨U, hUs, hUo, hpos⟩
        obtain ⟨N, hN⟩ := (DoubleJones.Raw.isOpen_iff.mp hUo).2.2 hpos
        refine ⟨(max N 0).toNat, trivial, fun p hp ↦ hUs ?_⟩
        cases p with
        | neg => exact hp.elim
        | pos => exact hpos
        | layer m y =>
          change ((max N 0).toNat : ℤ) ≤ m at hp
          exact hN m (by omega) y
      · rintro ⟨n, -, hsub⟩
        refine ⟨_, hsub, DoubleJones.Raw.isOpen_iff.mpr ⟨fun _ ↦ isOpen_const,
          fun h ↦ h.elim, fun _ ↦ ⟨(n : ℤ), fun _ hm _ ↦ hm⟩⟩, trivial⟩
    | layer m y =>
      obtain ⟨U, hU⟩ := Filter.exists_antitone_basis (𝓝 y)
      refine (Filter.HasCountableBasis.isCountablyGenerated
        (p := fun _ : ℕ ↦ True)
        (s := fun n : ℕ ↦ {p : DoubleJones.Raw L | match p with
          | .neg => False
          | .pos => False
          | .layer k z => k = m ∧ z ∈ U n})
        ⟨⟨?_⟩, to_countable _⟩)
      intro s
      rw [mem_nhds_iff]
      constructor
      · rintro ⟨V, hVs, hVo, hmy⟩
        have hVm : {z : L | DoubleJones.Raw.layer m z ∈ V} ∈ 𝓝 y :=
          ((DoubleJones.Raw.isOpen_iff.mp hVo).1 m).mem_nhds hmy
        obtain ⟨n, hn⟩ := hU.mem_iff.mp hVm
        refine ⟨n, trivial, fun p hp ↦ hVs ?_⟩
        cases p with
        | neg => exact hp.elim
        | pos => exact hp.elim
        | layer k z => rcases hp with ⟨rfl, hz⟩; exact hn hz
      · rintro ⟨n, -, hsub⟩
        obtain ⟨W, hWU, hWo, hyW⟩ := mem_nhds_iff.mp (hU.mem n)
        refine ⟨{p : DoubleJones.Raw L | match p with
          | .neg => False
          | .pos => False
          | .layer k z => k = m ∧ z ∈ W}, ?_, ?_, ⟨rfl, hyW⟩⟩
        · intro p hp
          apply hsub
          cases p with
          | neg => exact hp.elim
          | pos => exact hp.elim
          | layer k z => exact ⟨hp.1, hWU hp.2⟩
        · rw [DoubleJones.Raw.isOpen_iff]
          refine ⟨fun k ↦ ?_, fun h ↦ h.elim, fun h ↦ h.elim⟩
          by_cases hk : k = m
          · subst hk; simpa only [preimage_ofPred_eq, true_and, ofPred_mem_eq] using hWo
          · simp only [preimage_ofPred_eq, hk, false_and, ofPred_false, isOpen_empty]
  have : SequentialSpace (DoubleJones.Raw L) := inferInstance
  refine ⟨fun F hF ↦ ?_⟩
  rw [← isOpen_compl_iff]
  apply isOpen_coinduced.mpr
  rw [preimage_compl, isOpen_compl_iff]
  exact (hF.preimage continuous_coinduced_rng.seqContinuous).isClosed

/-- An embedding transfers failure of countable tightness. -/
private theorem not_countablyTightSpace_of_isInducing {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
    (hf : IsInducing f) (hX : ¬CountablyTightSpace X) : ¬CountablyTightSpace Y := by
  intro hY
  apply hX
  refine ⟨fun A x hx ↦ ?_⟩
  have hx' : f x ∈ closure (f '' A) := by
    rw [hf.closure_eq_preimage_closure_image] at hx
    exact hx
  obtain ⟨C, hCfA, hCc, hfxC⟩ := hY.out (f '' A) (f x) hx'
  have hpick : ∀ c : C, ∃ a ∈ A, f a = c.val := fun c ↦ hCfA c.property
  choose g hgA hgf using hpick
  let D : Set X := range g
  have hDA : D ⊆ A := by rintro _ ⟨c, rfl⟩; exact hgA c
  have hDc : D.Countable := by
    have : Countable C := hCc.to_subtype
    exact countable_range g
  have hxD : x ∈ closure D := by
    rw [hf.closure_eq_preimage_closure_image]
    have hCD : C ⊆ f '' D := fun c hc ↦ ⟨g ⟨c, hc⟩, mem_range_self _, hgf ⟨c, hc⟩⟩
    exact closure_mono hCD hfxC
  exact ⟨D, hDA, hDc, hxD⟩

/-- A closed embedding transfers failure of countable paracompactness. -/
private theorem not_countablyParacompactSpace_of_isClosedEmbedding {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
    (hf : IsClosedEmbedding f) (hX : ¬CountablyParacompactSpace X) :
    ¬CountablyParacompactSpace Y := fun _ ↦ hX hf.countablyParacompactSpace

/-- A closed embedding transfers failure of metacompactness. -/
private theorem not_metacompactSpace_of_isClosedEmbedding {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
    (hf : IsClosedEmbedding f) (hX : ¬MetacompactSpace X) :
    ¬MetacompactSpace Y := fun _ ↦ hX hf.metacompactSpace

/-- An embedding transfers failure of sequential discreteness. -/
private theorem not_sequentiallyDiscreteSpace_of_isEmbedding {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
    (hf : IsEmbedding f) (hX : ¬SequentiallyDiscreteSpace X) :
    ¬SequentiallyDiscreteSpace Y := by
  intro hY
  apply hX
  refine ⟨fun u a hu ↦ ?_⟩
  have hfu : Tendsto (f ∘ u) atTop (𝓝 (f a)) := (hf.continuous.tendsto a).comp hu
  filter_upwards [hY.eventually_eq_of_tendsto (f ∘ u) (f a) hfu] with n hn
  exact hf.injective hn

/-! ### General closures for `HewittBaseCondensation B` -/

section HewittBaseCondensationGeneral

open HewittBaseCondensation
open BernsteinNiemytzkiCorkscrew (gluing)

private theorem hewittBaseCondensation_cardinal_eq (B : Type) (hB : #B ≤ 𝔠) :
    #(HewittBaseCondensation B) = 𝔠 := by
  let e : HewittBaseCondensation B ≃ RawPoint B :=
    ⟨fun x ↦ x.toRaw, fun p ↦ ⟨p⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [Cardinal.mk_congr e, cardinal_rawPoint B, Cardinal.mk_sum, Cardinal.mk_real]
  simp only [Cardinal.lift_uzero]
  exact Cardinal.add_eq_right Cardinal.aleph0_le_continuum hB

private theorem hewittBaseCondensation_sequentialSpace (B : Type) [TopologicalSpace B]
    [SequentialSpace B] : SequentialSpace (HewittBaseCondensation B) := by
  have : FirstCountableTopology Niemytzki := Niemytzki.firstCountableTopology
  have : SequentialSpace BernsteinNiemytzkiCorkscrew.Space := sequentialSpace_doubleJones gluing
  refine ⟨fun F hF ↦ ?_⟩
  rw [HewittBaseCondensation.isClosed_iff]
  exact ⟨(hF.preimage HewittBaseCondensation.continuous_base.seqContinuous).isClosed,
    fun i ↦ (hF.preimage (HewittBaseCondensation.continuous_copy i).seqContinuous).isClosed⟩

private theorem hewittBaseCondensation_closedEmbedding_chart (B : Type) [TopologicalSpace B]
    (i : B ⊕ ℝ) (n : ℤ) :
    IsClosedEmbedding (HewittBaseCondensation.copy (HewittBaseCondensation.pairs B) i ∘
      gluing.chart n) := by
  have hband := HewittBaseCondensation.closedEmbedding_bandMap (B := B)
    (attach := HewittBaseCondensation.pairs B) n
  have hsig : IsClosedEmbedding
      (fun y : Niemytzki ↦ (⟨i, y⟩ : Σ _ : B ⊕ ℝ, Niemytzki)) :=
    IsClosedEmbedding.of_continuous_injective_isClosedMap
      (continuous_sigmaMk (σ := fun _ : B ⊕ ℝ ↦ Niemytzki) (i := i))
      (fun _ _ h ↦ by simpa only [Sigma.mk.injEq, heq_eq_eq, true_and] using h) (fun s hs ↦ by
        rw [isClosed_sigma_iff]
        intro j
        by_cases hj : j = i
        · subst hj
          have heq : (Sigma.mk (β := fun _ : B ⊕ ℝ ↦ Niemytzki) j) ⁻¹'
              ((fun y : Niemytzki ↦ (⟨j, y⟩ : Σ _ : B ⊕ ℝ, Niemytzki)) '' s) = s := by
            ext y; simp only [mem_preimage, mem_image, Sigma.mk.injEq, heq_eq_eq, true_and,
                exists_eq_right]
          rwa [heq]
        · have heq : (Sigma.mk (β := fun _ : B ⊕ ℝ ↦ Niemytzki) j) ⁻¹'
              ((fun y : Niemytzki ↦ (⟨i, y⟩ : Σ _ : B ⊕ ℝ, Niemytzki)) '' s) = ∅ := by
            ext y; simp only [mem_preimage, mem_image, Sigma.mk.injEq, Ne.symm hj, heq_eq_eq,
                false_and, and_false, exists_const, mem_empty_iff_false]
          rw [heq]; exact isClosed_empty)
  exact hband.comp hsig

private theorem hewittBaseCondensation_not_countablyParacompactSpace (B : Type)
    [TopologicalSpace B] : ¬CountablyParacompactSpace (HewittBaseCondensation B) :=
  not_countablyParacompactSpace_of_isClosedEmbedding
    (hewittBaseCondensation_closedEmbedding_chart B (.inr 0) 0)
    Niemytzki.not_countablyParacompactSpace

private theorem hewittBaseCondensation_not_metacompactSpace (B : Type) [TopologicalSpace B] :
    ¬MetacompactSpace (HewittBaseCondensation B) :=
  not_metacompactSpace_of_isClosedEmbedding
    (hewittBaseCondensation_closedEmbedding_chart B (.inr 0) 0)
    niemytzki_not_metacompactSpace

private theorem hewittBaseCondensation_not_limitPointCompact (B : Type) [TopologicalSpace B] :
    ¬(∀ s : Set (HewittBaseCondensation B), s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  intro h
  let y₀ : Niemytzki := Niemytzki.ofPlane (0, 2)
  let pt : ℕ → HewittBaseCondensation B := fun n ↦ ⟨.cork (.inr n) 0 y₀⟩
  have hpt_inj : Function.Injective pt := fun a b hab ↦ by
    have := congrArg (fun x : HewittBaseCondensation B ↦ x.toRaw) hab
    have : (a : ℝ) = (b : ℝ) := by simpa only [Nat.cast_inj, RawPoint.cork.injEq, Sum.inr.injEq,
        and_self, and_true, pt] using this
    exact_mod_cast this
  let S : Set (HewittBaseCondensation B) := range pt
  have hSinf : S.Infinite := infinite_range_of_injective hpt_inj
  obtain ⟨x, hx⟩ := h S hSinf
  -- Every subset of `S` is closed in `HewittBaseCondensation B` (finite preimage on every copy).
  have hclosed_sub : ∀ T ⊆ S, IsClosed T := by
    intro T hTS
    rw [HewittBaseCondensation.isClosed_iff]
    refine ⟨?_, fun i ↦ ?_⟩
    · have : HewittBaseCondensation.base (HewittBaseCondensation.pairs B) ⁻¹' T = ∅ := by
        ext b
        simp only [mem_preimage, mem_empty_iff_false, iff_false]
        intro hb
        obtain ⟨n, hn⟩ := hTS hb
        have := congrArg (fun z : HewittBaseCondensation B ↦ z.toRaw) hn
        cases this
      rw [this]; exact isClosed_empty
    · have hfin :
          (HewittBaseCondensation.copy (HewittBaseCondensation.pairs B) i ⁻¹' T).Finite := by
        let F : Set BernsteinNiemytzkiCorkscrew.Space :=
          {.neg, .pos, .point 0 y₀}
        have hFfin : F.Finite := ((finite_singleton _).insert _).insert _
        refine hFfin.subset fun t ht ↦ ?_
        cases t with
        | neg => exact Or.inl rfl
        | pos => exact Or.inr (Or.inl rfl)
        | point m y =>
          obtain ⟨n, hn⟩ := hTS ht
          have heq := congrArg (fun z : HewittBaseCondensation B ↦ z.toRaw) hn
          simp only [HewittBaseCondensation.copy, pt] at heq
          cases heq
          exact Or.inr (Or.inr rfl)
      exact hfin.isClosed
  have hUo : IsOpen (S \ {x})ᶜ := (hclosed_sub (S \ {x}) sdiff_subset).isOpen_compl
  have hxU : x ∈ (S \ {x})ᶜ := fun h ↦ h.2 rfl
  rw [accPt_iff_nhds] at hx
  obtain ⟨y, ⟨hyU, hyS⟩, hyne⟩ := hx _ (hUo.mem_nhds hxU)
  exact hyU ⟨hyS, hyne⟩

private theorem hewittBaseCondensation_not_hasCountableDispersionSet (B : Type)
    [TopologicalSpace B] : ¬HasCountableDispersionSet (HewittBaseCondensation B) := by
  intro ⟨S, hSc, htd⟩
  let idx : HewittBaseCondensation B → Option ℝ := fun x ↦
    match x.toRaw with
    | .base _ => none
    | .cork (.inl _) _ _ => none
    | .cork (.inr r) _ _ => some r
  have hex : ∃ r : ℝ, ∀ z ∈ S, idx z ≠ some r := by
    by_contra hno
    push Not at hno
    have hsub : range (some : ℝ → Option ℝ) ⊆ idx '' S := by
      rintro _ ⟨r, rfl⟩
      obtain ⟨z, hzS, hzr⟩ := hno r
      exact ⟨z, hzS, hzr⟩
    have hc : (range (some : ℝ → Option ℝ)).Countable := (hSc.image idx).mono hsub
    exact not_countable (α := ℝ) (countable_univ_iff.mp
      (countable_of_injective_of_countable_image (Option.some_injective ℝ).injOn
        (by simpa only [image_univ] using hc)))
  obtain ⟨r, hr⟩ := hex
  have hchart := hewittBaseCondensation_closedEmbedding_chart B (.inr r) 0
  have hpre : IsPreconnected (range (HewittBaseCondensation.copy (HewittBaseCondensation.pairs B)
      (.inr r) ∘ gluing.chart 0)) := by
    rw [← image_univ]
    have : PreconnectedSpace Niemytzki := inferInstance
    exact isPreconnected_univ.image _ hchart.continuous.continuousOn
  have hsub : range (HewittBaseCondensation.copy (HewittBaseCondensation.pairs B)
      (.inr r) ∘ gluing.chart 0) ⊆ Sᶜ := by
    rintro _ ⟨y, rfl⟩ hmem
    exact hr _ hmem rfl
  have heq := htd _ hsub hpre (mem_range_self (Niemytzki.axisPt 0))
    (mem_range_self (Niemytzki.axisPt 1))
  have h1 := congrArg (fun p : Niemytzki ↦ p.toPlane.1) (hchart.injective heq)
  simp only [Niemytzki.toPlane_axisPt, zero_ne_one] at h1

private theorem hewittBaseCondensation_not_secondCategory (B : Type) [TopologicalSpace B] :
    ¬¬IsMeagre (univ : Set (HewittBaseCondensation B)) := by
  rw [not_not, ← HewittBaseCondensation.range_base_union_iUnion_band
    (attach := HewittBaseCondensation.pairs B)]
  have hbase_nd : IsNowhereDense
      (range (HewittBaseCondensation.base (HewittBaseCondensation.pairs B))) := by
    refine isNowhereDense_of_closed_interior_empty
      (HewittBaseCondensation.isClosedEmbedding_base (B := B)
        (attach := HewittBaseCondensation.pairs B)).isClosed_range ?_
    ext z
    simp only [mem_empty_iff_false, iff_false]
    intro hz
    let j := (HewittBaseCondensation.pairs B).symm (z.toRaw, z.toRaw)
    have hjpos : HewittBaseCondensation.copy (HewittBaseCondensation.pairs B) j .pos = z :=
      HewittBaseCondensation.Condensed.ext (by simp only [copy, Equiv.apply_symm_apply, j])
    have hopen : IsOpen (gluing.quotient ⁻¹'
        (HewittBaseCondensation.copy (HewittBaseCondensation.pairs B) j ⁻¹'
          interior (range (HewittBaseCondensation.base (HewittBaseCondensation.pairs B))))) :=
      isOpen_coinduced.mp (isOpen_interior.preimage (HewittBaseCondensation.continuous_copy j))
    have hpos : DoubleJones.Raw.pos ∈ gluing.quotient ⁻¹'
        (HewittBaseCondensation.copy (HewittBaseCondensation.pairs B) j ⁻¹'
          interior (range (HewittBaseCondensation.base (HewittBaseCondensation.pairs B)))) := by
      change HewittBaseCondensation.copy (HewittBaseCondensation.pairs B) j .pos ∈
        interior (range (HewittBaseCondensation.base (HewittBaseCondensation.pairs B)))
      exact hjpos.symm ▸ hz
    obtain ⟨N, hN⟩ := (DoubleJones.Raw.isOpen_iff.mp hopen).2.2 hpos
    let y₀ : Niemytzki := Niemytzki.ofPlane (0, 2)
    have hmem : HewittBaseCondensation.copy (HewittBaseCondensation.pairs B) j
        (gluing.chart N y₀) ∈
        range (HewittBaseCondensation.base (HewittBaseCondensation.pairs B)) :=
      interior_subset (hN N le_rfl y₀)
    obtain ⟨b, hb⟩ := hmem
    have := congrArg (fun x : HewittBaseCondensation B ↦ x.toRaw) hb
    cases this
  have hband_nd : ∀ n : ℤ, IsNowhereDense
      (range (HewittBaseCondensation.bandMap (HewittBaseCondensation.pairs B) n)) := by
    intro n
    refine isNowhereDense_of_closed_interior_empty
      (HewittBaseCondensation.closedEmbedding_bandMap (B := B)
        (attach := HewittBaseCondensation.pairs B) n).isClosed_range ?_
    ext z
    simp only [mem_empty_iff_false, iff_false]
    intro hz
    let j := (HewittBaseCondensation.pairs B).symm (z.toRaw, z.toRaw)
    have hjpos : HewittBaseCondensation.copy (HewittBaseCondensation.pairs B) j .pos = z :=
      HewittBaseCondensation.Condensed.ext (by simp only [copy, Equiv.apply_symm_apply, j])
    have hopen : IsOpen (gluing.quotient ⁻¹'
        (HewittBaseCondensation.copy (HewittBaseCondensation.pairs B) j ⁻¹'
          interior (range (HewittBaseCondensation.bandMap (HewittBaseCondensation.pairs B) n)))) :=
      isOpen_coinduced.mp (isOpen_interior.preimage (HewittBaseCondensation.continuous_copy j))
    have hpos : DoubleJones.Raw.pos ∈ gluing.quotient ⁻¹'
        (HewittBaseCondensation.copy (HewittBaseCondensation.pairs B) j ⁻¹'
          interior (range
            (HewittBaseCondensation.bandMap (HewittBaseCondensation.pairs B) n))) := by
      change HewittBaseCondensation.copy (HewittBaseCondensation.pairs B) j .pos ∈
        interior (range (HewittBaseCondensation.bandMap (HewittBaseCondensation.pairs B) n))
      exact hjpos.symm ▸ hz
    obtain ⟨N, hN⟩ := (DoubleJones.Raw.isOpen_iff.mp hopen).2.2 hpos
    let y₀ : Niemytzki := Niemytzki.ofPlane (0, 2)
    let m : ℤ := max N (max n (-n) + 3)
    have hmem : HewittBaseCondensation.copy (HewittBaseCondensation.pairs B) j
        (gluing.chart m y₀) ∈
        range (HewittBaseCondensation.bandMap (HewittBaseCondensation.pairs B) n) :=
      interior_subset (hN m (le_max_left _ _) y₀)
    obtain ⟨⟨i', y'⟩, heq⟩ := hmem
    have hraw := congrArg (fun x : HewittBaseCondensation B ↦ x.toRaw) heq
    have hlevel : gluing.slot n y' = gluing.slot m y₀ := by
      change RawPoint.cork i' (gluing.slot n y') y' =
        RawPoint.cork j (gluing.slot m y₀) y₀ at hraw
      exact (RawPoint.cork.inj hraw).2.1
    have hnotH : y₀ ∉ gluing.H := by
      rintro ⟨x, -, hx⟩
      have h2 := congrArg Prod.snd (congrArg Niemytzki.toPlane hx)
      simp only [Niemytzki.toPlane_axisPt, Nat.ofNat_nonneg, Niemytzki.toPlane_ofPlane,
          OfNat.zero_ne_ofNat, y₀] at h2
    have hnotK : y₀ ∉ gluing.K := by
      rintro ⟨x, -, hx⟩
      have h2 := congrArg Prod.snd (congrArg Niemytzki.toPlane hx)
      simp only [Niemytzki.toPlane_axisPt, Nat.ofNat_nonneg, Niemytzki.toPlane_ofPlane,
          OfNat.zero_ne_ofNat, y₀] at h2
    have hslot_m : gluing.slot m y₀ = m := by
      simp only [DoubleJones.Data.slot, hnotH, hnotK, ↓reduceIte]
    rw [hslot_m] at hlevel
    have hbound : gluing.slot n y' ≤ max n (-n) + 1 := by
      simp only [DoubleJones.Data.slot]; split_ifs <;> omega
    have hmn : max n (-n) + 3 ≤ m := le_max_right _ _
    omega
  exact hbase_nd.isMeagre.union (isMeagre_iUnion fun n ↦ (hband_nd n).isMeagre)

/-- Positive tail `{m ≥ 2} ∪ {.pos}` is open in any double-Jones corkscrew. -/
private theorem isOpen_posTail_doubleJones {Y : Type*} [TopologicalSpace Y]
    (d : DoubleJones.Data Y) :
    IsOpen ({t : DoubleJones.Space d | match t with
      | .neg => False
      | .pos => True
      | .point m _ => 2 ≤ m}) := by
  rw [isOpen_coinduced, DoubleJones.Raw.isOpen_iff]
  refine ⟨fun n ↦ ?_, ⟨fun h ↦ h.elim, fun _ ↦ ⟨4, fun n hn y ↦ ?_⟩⟩⟩
  · change IsOpen {y : Y | 2 ≤ d.slot n y}
    by_cases h4 : 4 ≤ n
    · have heq : {y : Y | 2 ≤ d.slot n y} = univ := by
        ext y; simp only [Set.mem_ofPred_eq, mem_univ, iff_true, DoubleJones.Data.slot]
        split_ifs <;> omega
      rw [heq]; exact isOpen_univ
    · by_cases h3 : n = 3
      · subst h3
        have heq : {y : Y | 2 ≤ d.slot 3 y} = d.Hᶜ := by
          ext y; simp only [Set.mem_ofPred_eq, mem_compl_iff, DoubleJones.Data.slot]
          split_ifs with hH hK <;> simp [hH]
        rw [heq]; exact d.closedH.isOpen_compl
      · by_cases h2 : n = 2
        · subst h2
          have heq : {y : Y | 2 ≤ d.slot 2 y} = (d.H ∪ d.K)ᶜ := by
            ext y
            simp only [Set.mem_ofPred_eq, mem_compl_iff, mem_union, not_or, DoubleJones.Data.slot]
            by_cases hH : y ∈ d.H <;> by_cases hK : y ∈ d.K <;> simp [hH, hK]
          rw [heq]; exact (d.closedH.union d.closedK).isOpen_compl
        · have heq : {y : Y | 2 ≤ d.slot n y} = ∅ := by
            ext y
            simp only [Set.mem_ofPred_eq, mem_empty_iff_false, iff_false, DoubleJones.Data.slot]
            split_ifs <;> omega
          rw [heq]; exact isOpen_empty
  · change 2 ≤ d.slot n y
    simp only [DoubleJones.Data.slot]
    split_ifs <;> omega

/-- Negative tail `{m ≤ -2} ∪ {.neg}` is open in any double-Jones corkscrew. -/
private theorem isOpen_negTail_doubleJones {Y : Type*} [TopologicalSpace Y]
    (d : DoubleJones.Data Y) :
    IsOpen ({t : DoubleJones.Space d | match t with
      | .neg => True
      | .pos => False
      | .point m _ => m ≤ -2}) := by
  rw [isOpen_coinduced, DoubleJones.Raw.isOpen_iff]
  refine ⟨fun n ↦ ?_, ⟨fun _ ↦ ⟨-4, fun n hn y ↦ ?_⟩, fun h ↦ h.elim⟩⟩
  · change IsOpen {y : Y | d.slot n y ≤ -2}
    by_cases h4 : n ≤ -4
    · have heq : {y : Y | d.slot n y ≤ -2} = univ := by
        ext y; simp only [Set.mem_ofPred_eq, mem_univ, iff_true, DoubleJones.Data.slot]
        split_ifs <;> omega
      rw [heq]; exact isOpen_univ
    · by_cases h3 : n = -3
      · subst h3
        have heq : {y : Y | d.slot (-3) y ≤ -2} = d.Kᶜ := by
          ext y; simp only [Set.mem_ofPred_eq, mem_compl_iff, DoubleJones.Data.slot]
          by_cases hH : y ∈ d.H <;> by_cases hK : y ∈ d.K
          · exact (Set.disjoint_left.mp d.disjoint hH hK).elim
          · simp only [hH, ↓reduceIte, Int.reduceNeg, Int.reduceDiv, Std.le_refl, hK,
              not_false_eq_true]
          · simp only [hH, ↓reduceIte, hK, Int.reduceNeg, Int.reduceAdd, ne_eq,
              OfNat.ofNat_ne_zero, not_false_eq_true, Int.neg_ediv_self, neg_le_neg_iff,
              Nat.not_ofNat_le_one, not_true_eq_false]
          · simp only [hH, ↓reduceIte, hK, Int.reduceNeg, neg_le_neg_iff, Int.reduceLE,
              not_false_eq_true]
        rw [heq]; exact d.closedK.isOpen_compl
      · by_cases h2 : n = -2
        · subst h2
          have heq : {y : Y | d.slot (-2) y ≤ -2} = (d.H ∪ d.K)ᶜ := by
            ext y
            simp only [Set.mem_ofPred_eq, mem_compl_iff, mem_union, not_or, DoubleJones.Data.slot]
            by_cases hH : y ∈ d.H <;> by_cases hK : y ∈ d.K <;> simp [hH, hK]
          rw [heq]; exact (d.closedH.union d.closedK).isOpen_compl
        · have heq : {y : Y | d.slot n y ≤ -2} = ∅ := by
            ext y
            simp only [Set.mem_ofPred_eq, mem_empty_iff_false, iff_false, DoubleJones.Data.slot]
            split_ifs <;> omega
          rw [heq]; exact isOpen_empty
  · change d.slot n y ≤ -2
    simp only [DoubleJones.Data.slot]
    split_ifs <;> omega

private theorem hewittBaseCondensation_not_ccc (B : Type) [TopologicalSpace B] :
    ¬∀ S : Set (Set (HewittBaseCondensation B)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  classical
  intro hccc
  let B₀ : Set Niemytzki := {y : Niemytzki | dist y.toPlane (0, 2) < 1 / 2}
  have hB₀o : IsOpen B₀ :=
    isOpen_lt (Niemytzki.continuous_toPlane.dist continuous_const) continuous_const
  have hB₀_pos : ∀ y ∈ B₀, 0 < y.toPlane.2 := fun y hy ↦ by
    have h1 : |y.toPlane.2 - 2| ≤ dist y.toPlane (0, 2) := Real.dist_eq _ _ ▸ le_max_right _ _
    have h2 : dist y.toPlane (0, 2) < 1 / 2 := hy
    linarith [abs_le.mp h1]
  have hB₀_disjH : ∀ y ∈ B₀, y ∉ gluing.H := by
    rintro y hy ⟨x, -, hx⟩
    have h2 := congrArg Prod.snd (congrArg Niemytzki.toPlane hx)
    simp only [Niemytzki.toPlane_axisPt] at h2
    linarith [hB₀_pos y hy]
  have hB₀_disjK : ∀ y ∈ B₀, y ∉ gluing.K := by
    rintro y hy ⟨x, -, hx⟩
    have h2 := congrArg Prod.snd (congrArg Niemytzki.toPlane hx)
    simp only [Niemytzki.toPlane_axisPt] at h2
    linarith [hB₀_pos y hy]
  let S₀ (r : ℝ) : (B ⊕ ℝ) → Set BernsteinNiemytzkiCorkscrew.Space := fun i ↦
    if i = .inr r then {t | match t with
      | .neg => False
      | .pos => False
      | .point m y => m = 0 ∧ y ∈ B₀} else ∅
  let T : (B ⊕ ℝ) → Bool → Set BernsteinNiemytzkiCorkscrew.Space := fun _ b ↦
    match b with
    | false => {t | match t with | .neg => True | .pos => False | .point m _ => m ≤ -2}
    | true => {t | match t with | .neg => False | .pos => True | .point m _ => 2 ≤ m}
  let U (r : ℝ) : Set (HewittBaseCondensation B) :=
    HewittBaseCondensation.grow (HewittBaseCondensation.pairs B) ∅ (S₀ r) T
  have hS₀_open : ∀ r i, IsOpen (S₀ r i) := by
    intro r i
    dsimp only [S₀]
    split_ifs
    · apply isOpen_coinduced.mpr
      rw [DoubleJones.Raw.isOpen_iff]
      refine ⟨fun m ↦ ?_, fun h ↦ h.elim, fun h ↦ h.elim⟩
      by_cases hm : m = 0
      · subst hm
        have heq : DoubleJones.Raw.layer 0 ⁻¹' (gluing.quotient ⁻¹'
            {t : BernsteinNiemytzkiCorkscrew.Space | match t with
              | .neg => False | .pos => False | .point m y => m = 0 ∧ y ∈ B₀}) = B₀ := by
          ext y
          simp only [Set.mem_preimage, Set.mem_ofPred_eq, DoubleJones.Data.quotient]
          constructor
          · rintro ⟨_, hy⟩; exact hy
          · intro hy
            refine ⟨?_, hy⟩
            unfold DoubleJones.Data.slot
            simp only [hB₀_disjH y hy, ↓reduceIte, hB₀_disjK y hy]
        rw [heq]; exact hB₀o
      · have heq : DoubleJones.Raw.layer m ⁻¹' (gluing.quotient ⁻¹'
            {t : BernsteinNiemytzkiCorkscrew.Space | match t with
              | .neg => False | .pos => False | .point m y => m = 0 ∧ y ∈ B₀}) = ∅ := by
          ext y
          simp only [Set.mem_preimage, Set.mem_ofPred_eq, mem_empty_iff_false, iff_false,
            DoubleJones.Data.quotient]
          rintro ⟨hslot, hy⟩
          unfold DoubleJones.Data.slot at hslot
          simp only [hB₀_disjH y hy, hB₀_disjK y hy, ↓reduceIte] at hslot
          exact hm hslot
        rw [heq]; exact isOpen_empty
    · exact isOpen_empty
  have hT_open : ∀ i b, IsOpen (T i b) := fun _ b ↦ by
    cases b
    · exact isOpen_negTail_doubleJones gluing
    · exact isOpen_posTail_doubleJones gluing
  have hS₀_notip : ∀ r i c, HewittBaseCondensation.tip c ∉ S₀ r i := by
    intro r i c
    dsimp only [S₀, HewittBaseCondensation.tip]
    split_ifs <;> cases c <;> simp
  have hT_tip : ∀ i b c, HewittBaseCondensation.tip c ∈ T i b ↔ c = b := by
    intro i b c
    cases b <;> cases c <;> simp [T, HewittBaseCondensation.tip]
  have hU_open : ∀ r, IsOpen (U r) := fun r ↦
    HewittBaseCondensation.isOpen_grow (hS₀_notip r) hT_tip isOpen_empty (hS₀_open r) hT_open
  have hU_mem : ∀ r : ℝ,
      (⟨.cork (.inr r) 0 (Niemytzki.ofPlane (0, 2))⟩ : HewittBaseCondensation B) ∈ U r := by
    intro r
    have hpre := HewittBaseCondensation.preimage_copy_grow
      (attach := HewittBaseCondensation.pairs B) (S₀ := ∅) (hS₀_notip r) hT_tip (i := .inr r)
    have hmem : (DoubleJones.Space.point 0 (Niemytzki.ofPlane (0, 2)) :
        BernsteinNiemytzkiCorkscrew.Space) ∈ S₀ r (.inr r) := by
      simp only [one_div, mem_ofPred_eq, ↓reduceIte, Nat.ofNat_nonneg, Niemytzki.toPlane_ofPlane,
          dist_self, inv_pos, Nat.ofNat_pos, and_self, S₀, B₀]
    have hmem' : (DoubleJones.Space.point 0 (Niemytzki.ofPlane (0, 2)) :
        BernsteinNiemytzkiCorkscrew.Space) ∈
        HewittBaseCondensation.copy (HewittBaseCondensation.pairs B) (.inr r) ⁻¹' U r := by
      rw [hpre]; exact Or.inl hmem
    exact hmem'
  have hU_disj : ∀ r s : ℝ, r ≠ s → Disjoint (U r) (U s) := by
    intro r s hrs
    rw [Set.disjoint_left]
    intro x hxr hxs
    have hsub : U r ⊆ (U s)ᶜ := by
      apply HewittBaseCondensation.grow_subset
      · intro _ hb; exact hb.elim
      · intro i k y ht hts
        change DoubleJones.Space.point k y ∈
          HewittBaseCondensation.copy (HewittBaseCondensation.pairs B) i ⁻¹' U s at hts
        rw [HewittBaseCondensation.preimage_copy_grow (S₀ := ∅) (hS₀_notip s) hT_tip] at hts
        dsimp only [S₀] at ht
        split_ifs at ht with hi
        · rcases hts with hs1 | hs2
          · dsimp only [S₀] at hs1
            split_ifs at hs1 with hi2
            · exact hrs (Sum.inr.inj (hi.symm.trans hi2))
            · exact hs1
          · obtain ⟨c, -, htc⟩ := mem_iUnion₂.mp hs2
            cases c <;> (simp only [T, Set.mem_ofPred_eq] at htc ht; omega)
        · exact ht
      · intro i k y b hnot ht hts
        change DoubleJones.Space.point k y ∈
          HewittBaseCondensation.copy (HewittBaseCondensation.pairs B) i ⁻¹' U s at hts
        rw [HewittBaseCondensation.preimage_copy_grow (S₀ := ∅) (hS₀_notip s) hT_tip] at hts
        rcases hts with hs1 | hs2
        · dsimp only [S₀] at hs1
          split_ifs at hs1
          · cases b <;> simp only [T, Set.mem_ofPred_eq] at ht hs1 <;> omega
          · exact hs1
        · obtain ⟨c, hc, htc⟩ := mem_iUnion₂.mp hs2
          cases b <;> cases c
          · exact hnot hc
          · simp only [T, Set.mem_ofPred_eq] at ht htc; omega
          · simp only [T, Set.mem_ofPred_eq] at ht htc; omega
          · exact hnot hc
    exact hsub hxr hxs
  have hU_inj : Function.Injective U := by
    intro r s heq
    by_contra hne
    exact Set.disjoint_left.mp (hU_disj r s hne) (hU_mem r) (heq ▸ hU_mem r)
  have hcnt : (range U).Countable := hccc (range U)
    (forall_mem_range.mpr fun r ↦ ⟨hU_open r, _, hU_mem r⟩)
    (by rintro _ ⟨r, rfl⟩ _ ⟨s, rfl⟩ hne; exact hU_disj r s fun h ↦ hne (h ▸ rfl))
  exact not_countable (α := ℝ) (countable_univ_iff.mp (by simpa using hcnt.preimage hU_inj))

private theorem hewittBaseCondensation_tendsto_pos (B : Type) [TopologicalSpace B] (j : B ⊕ ℝ) :
    Tendsto (fun n : ℕ ↦ HewittBaseCondensation.copy (HewittBaseCondensation.pairs B) j
      (.point ((n : ℤ) + 2) (Niemytzki.ofPlane (0, 2)))) atTop
      (𝓝 (HewittBaseCondensation.copy (HewittBaseCondensation.pairs B) j .pos)) := by
  let y₀ : Niemytzki := Niemytzki.ofPlane (0, 2)
  have hnotH : y₀ ∉ gluing.H := by
    rintro ⟨x, -, hx⟩
    have h2 := congrArg Prod.snd (congrArg Niemytzki.toPlane hx)
    simp only [Niemytzki.toPlane_axisPt, Nat.ofNat_nonneg, Niemytzki.toPlane_ofPlane,
        OfNat.zero_ne_ofNat, y₀] at h2
  have hnotK : y₀ ∉ gluing.K := by
    rintro ⟨x, -, hx⟩
    have h2 := congrArg Prod.snd (congrArg Niemytzki.toPlane hx)
    simp only [Niemytzki.toPlane_axisPt, Nat.ofNat_nonneg, Niemytzki.toPlane_ofPlane,
        OfNat.zero_ne_ofNat, y₀] at h2
  have hslot_y0 : ∀ m : ℤ, gluing.slot m y₀ = m := fun m ↦ by
    simp only [DoubleJones.Data.slot, hnotH, hnotK, ↓reduceIte]
  have h1 : Tendsto (fun n : ℕ ↦ (DoubleJones.Space.point ((n : ℤ) + 2) y₀ :
      BernsteinNiemytzkiCorkscrew.Space)) atTop (𝓝 .pos) := by
    rw [tendsto_nhds]
    intro W hWo hposW
    have hraw : IsOpen (gluing.quotient ⁻¹' W) := isOpen_coinduced.mp hWo
    obtain ⟨N, hN⟩ := (DoubleJones.Raw.isOpen_iff.mp hraw).2.2 hposW
    refine eventually_atTop.mpr ⟨(max N 0).toNat, fun n hn ↦ ?_⟩
    have hmem := hN ((n : ℤ) + 2) (by omega) y₀
    change DoubleJones.Space.point (gluing.slot ((n : ℤ) + 2) y₀) y₀ ∈ W at hmem
    rwa [hslot_y0] at hmem
  exact ((HewittBaseCondensation.continuous_copy j).tendsto .pos).comp h1

private theorem hewittBaseCondensation_not_frechetUrysohnSpace (B : Type) [TopologicalSpace B] :
    ¬FrechetUrysohnSpace (HewittBaseCondensation B) := by
  intro hfu
  let y₀ : Niemytzki := Niemytzki.ofPlane (0, 2)
  have htendsto_pos := hewittBaseCondensation_tendsto_pos B
  let p : HewittBaseCondensation B := ⟨.cork (.inr 0) 0 y₀⟩
  let i₀ : B ⊕ ℝ := (HewittBaseCondensation.pairs B).symm (p.toRaw, p.toRaw)
  have hi₀_pos : HewittBaseCondensation.copy (HewittBaseCondensation.pairs B) i₀ .pos = p :=
    HewittBaseCondensation.Condensed.ext (by simp only [copy, Equiv.apply_symm_apply, i₀])
  let y : ℕ → HewittBaseCondensation B := fun n ↦
    ⟨.cork i₀ ((n : ℤ) + 2) y₀⟩
  have hy_tendsto : Tendsto y atTop (𝓝 p) := hi₀_pos ▸ htendsto_pos i₀
  have hy_inj : Function.Injective y := fun a b h ↦ by
    have := congrArg (fun x : HewittBaseCondensation B ↦ x.toRaw) h
    simp only [y, RawPoint.cork.injEq] at this
    omega
  let j : ℕ → B ⊕ ℝ := fun n ↦ (HewittBaseCondensation.pairs B).symm ((y n).toRaw, (y n).toRaw)
  have hj_inj : Function.Injective j := fun a b h ↦
    hy_inj (HewittBaseCondensation.Condensed.ext
      (congrArg Prod.fst ((HewittBaseCondensation.pairs B).symm.injective h)))
  have hj_pos : ∀ n,
      HewittBaseCondensation.copy (HewittBaseCondensation.pairs B) (j n) .pos = y n :=
    fun n ↦ HewittBaseCondensation.Condensed.ext (by simp only [copy, Equiv.apply_symm_apply, j])
  have hj_ne_i₀ : ∀ n, j n ≠ i₀ := fun n h ↦ by
    have h1 := congrArg Prod.fst ((HewittBaseCondensation.pairs B).symm.injective h)
    simp only [y, p, RawPoint.cork.injEq] at h1
    omega
  let z : ℕ → ℕ → HewittBaseCondensation B := fun n m ↦ ⟨.cork (j n) ((m : ℤ) + 2) y₀⟩
  have hz_tendsto : ∀ n, Tendsto (z n) atTop (𝓝 (y n)) := fun n ↦ hj_pos n ▸ htendsto_pos (j n)
  let A : Set (HewittBaseCondensation B) := {x | ∃ n m, x = z n m}
  have hpA : p ∈ closure A := by
    have hyA : ∀ n, y n ∈ closure A := fun n ↦
      mem_closure_of_tendsto (hz_tendsto n) (Eventually.of_forall fun m ↦ ⟨n, m, rfl⟩)
    exact closure_minimal (by rintro _ ⟨n, rfl⟩; exact hyA n) isClosed_closure
      (mem_closure_of_tendsto hy_tendsto (Eventually.of_forall fun n ↦ mem_range_self n))
  obtain ⟨u, huA, hut⟩ := hfu.closure_subset_seqClosure A hpA
  choose n m hnm using huA
  by_cases hbdd : BddAbove (range n)
  · obtain ⟨N, hN⟩ := hbdd
    let F : Set (HewittBaseCondensation B) :=
      {x | (∃ a ≤ N, ∃ b, x = z a b) ∨ (∃ a ≤ N, x = y a)}
    have hFcl : IsClosed F := by
      rw [HewittBaseCondensation.isClosed_iff]
      refine ⟨?_, fun i ↦ ?_⟩
      · have : HewittBaseCondensation.base (HewittBaseCondensation.pairs B) ⁻¹' F = ∅ := by
          ext b; simp only [mem_preimage, mem_empty_iff_false, iff_false]
          rintro (⟨a, _, c, h⟩ | ⟨a, _, h⟩)
          · have := congrArg (fun x : HewittBaseCondensation B ↦ x.toRaw) h; cases this
          · have := congrArg (fun x : HewittBaseCondensation B ↦ x.toRaw) h; cases this
        rw [this]; exact isClosed_empty
      · -- Preimage under `copy i`:
        by_cases hi : ∃ a ≤ N, i = j a
        · obtain ⟨a, haN, rfl⟩ := hi
          have hpre_eq : HewittBaseCondensation.copy (HewittBaseCondensation.pairs B) (j a) ⁻¹' F =
              {.neg, .pos} ∪ range (fun b : ℕ ↦ (DoubleJones.Space.point ((b : ℤ) + 2) y₀ :
                BernsteinNiemytzkiCorkscrew.Space)) := by
            ext t
            cases t with
            | neg =>
              simp only [mem_preimage, mem_union, mem_insert_iff, mem_singleton_iff, true_or,
                iff_true]
              right; exact ⟨a, haN, HewittBaseCondensation.Condensed.ext
                (by simp only [copy, Equiv.apply_symm_apply, j])⟩
            | pos =>
              simp only [mem_preimage, mem_union, mem_insert_iff, mem_singleton_iff, or_true,
                true_or, iff_true]
              right; exact ⟨a, haN, hj_pos a⟩
            | point k w =>
              simp only [mem_preimage, mem_union, mem_insert_iff, mem_singleton_iff, mem_range]
              constructor
              · rintro (⟨a', _, b, h⟩ | ⟨a', _, h⟩)
                · have hraw := congrArg (fun x : HewittBaseCondensation B ↦ x.toRaw) h
                  simp only [HewittBaseCondensation.copy, z, RawPoint.cork.injEq] at hraw
                  exact Or.inr ⟨b, by rw [hraw.2.1, hraw.2.2]⟩
                · have hraw := congrArg (fun x : HewittBaseCondensation B ↦ x.toRaw) h
                  simp only [HewittBaseCondensation.copy, y, RawPoint.cork.injEq] at hraw
                  exact (hj_ne_i₀ a hraw.1).elim
              · rintro ((h | h) | ⟨b, hb⟩)
                · cases h
                · cases h
                · left; exact ⟨a, haN, b, by
                    cases hb; rfl⟩
          rw [hpre_eq]
          rw [← isOpen_compl_iff]
          apply isOpen_coinduced.mpr
          rw [DoubleJones.Raw.isOpen_iff]
          refine ⟨fun k ↦ ?_, fun h ↦ (h (Or.inl (Or.inl rfl))).elim,
            fun h ↦ (h (Or.inl (Or.inr rfl))).elim⟩
          have hfin : {w : Niemytzki | gluing.quotient (.layer k w) ∈
              {.neg, .pos} ∪ range (fun b : ℕ ↦ (DoubleJones.Space.point ((b : ℤ) + 2) y₀ :
                BernsteinNiemytzkiCorkscrew.Space))} ⊆ {y₀} := by
            intro w hw
            rcases hw with (h | h) | ⟨b, hb⟩
            · cases h
            · cases h
            · exact mem_singleton_iff.mpr (DoubleJones.Space.point.inj hb).2.symm
          exact ((finite_singleton y₀).subset hfin).isClosed.isOpen_compl
        · -- `i ≠ j a` for all `a ≤ N`: preimage is finite.
          have hfin : (HewittBaseCondensation.copy (HewittBaseCondensation.pairs B) i ⁻¹'
              F).Finite := by
            let finSet : Set BernsteinNiemytzkiCorkscrew.Space :=
              {.neg, .pos} ∪ (fun a : ℕ ↦ (DoubleJones.Space.point ((a : ℤ) + 2) y₀ :
                BernsteinNiemytzkiCorkscrew.Space)) '' Iic N
            have hfs : finSet.Finite :=
              ((finite_singleton _).insert _).union ((finite_Iic N).image _)
            refine hfs.subset fun t ht ↦ ?_
            cases t with
            | neg => exact Or.inl (Or.inl rfl)
            | pos => exact Or.inl (Or.inr rfl)
            | point k w =>
              rcases ht with ⟨a, haN, b, h⟩ | ⟨a, haN, h⟩
              · have hraw := congrArg (fun x : HewittBaseCondensation B ↦ x.toRaw) h
                simp only [HewittBaseCondensation.copy, z, RawPoint.cork.injEq] at hraw
                exact (hi ⟨a, haN, hraw.1⟩).elim
              · have hraw := congrArg (fun x : HewittBaseCondensation B ↦ x.toRaw) h
                simp only [HewittBaseCondensation.copy, y, RawPoint.cork.injEq] at hraw
                exact Or.inr ⟨a, haN, by rw [hraw.2.1, hraw.2.2]⟩
          exact hfin.isClosed
    have hpF : p ∉ F := by
      rintro (⟨a, _, b, h⟩ | ⟨a, _, h⟩)
      · have := congrArg (fun x : HewittBaseCondensation B ↦ x.toRaw) h
        simp only [p, z, RawPoint.cork.injEq] at this; omega
      · have := congrArg (fun x : HewittBaseCondensation B ↦ x.toRaw) h
        simp only [p, y, RawPoint.cork.injEq] at this; omega
    obtain ⟨k, hk⟩ := (hut.eventually (hFcl.isOpen_compl.mem_nhds hpF)).exists
    exact hk (Or.inl ⟨n k, hN (mem_range_self k), m k, hnm k⟩)
  · -- Unbounded `n`: extract a subsequence with strictly increasing `n`, giving a closed set
    -- missing `p`.
    have hinf_n : ∀ K : ℕ, ∃ k, K < n k := by
      intro K; by_contra hle; push Not at hle
      exact hbdd ⟨K, by rintro _ ⟨k, rfl⟩; exact hle k⟩
    have hstep : ∀ prev : ℕ, ∃ k, prev < k ∧ n prev < n k := by
      intro prev
      let K := max (n prev) ((Finset.range (prev + 1)).sup n)
      obtain ⟨k, hk⟩ := hinf_n K
      refine ⟨k, ?_, lt_of_le_of_lt (le_max_left _ _) hk⟩
      by_contra hle; push Not at hle
      have : n k ≤ K := le_trans (Finset.le_sup (f := n) (Finset.mem_range.mpr (by omega)))
        (le_max_right _ _)
      omega
    let e : ℕ → ℕ := Nat.rec 0 fun _ prev ↦ Classical.choose (hstep prev)
    have he_spec : ∀ r, e r < e (r + 1) ∧ n (e r) < n (e (r + 1)) :=
      fun r ↦ Classical.choose_spec (hstep (e r))
    have he_strict : StrictMono e := strictMono_nat_of_lt_succ fun r ↦ (he_spec r).1
    have hne_strict : StrictMono (n ∘ e) := strictMono_nat_of_lt_succ fun r ↦ (he_spec r).2
    let T : Set (HewittBaseCondensation B) := range (u ∘ e)
    have hTcl : IsClosed T := by
      rw [HewittBaseCondensation.isClosed_iff]
      refine ⟨?_, fun i ↦ ?_⟩
      · have : HewittBaseCondensation.base (HewittBaseCondensation.pairs B) ⁻¹' T = ∅ := by
          ext b; simp only [mem_preimage, mem_empty_iff_false, iff_false]
          rintro ⟨r, hr⟩
          have hr' := hr.symm.trans (hnm (e r))
          have := congrArg (fun x : HewittBaseCondensation B ↦ x.toRaw) hr'; cases this
        rw [this]; exact isClosed_empty
      · have hfin :
          (HewittBaseCondensation.copy (HewittBaseCondensation.pairs B) i ⁻¹' T).Finite := by
          by_cases hi : ∃ r, i = j (n (e r))
          · obtain ⟨r₀, hr₀⟩ := hi
            let F : Set BernsteinNiemytzkiCorkscrew.Space :=
              {.neg, .pos, .point ((m (e r₀) : ℤ) + 2) y₀}
            have hFfin : F.Finite := ((finite_singleton _).insert _).insert _
            refine hFfin.subset fun t ht ↦ ?_
            cases t with
            | neg => exact Or.inl rfl
            | pos => exact Or.inr (Or.inl rfl)
            | point k w =>
              obtain ⟨r, hr⟩ := ht
              have hr' := hr.symm.trans (hnm (e r))
              have hraw := congrArg (fun x : HewittBaseCondensation B ↦ x.toRaw) hr'
              simp only [HewittBaseCondensation.copy, z, RawPoint.cork.injEq] at hraw
              have hrr : r = r₀ := hne_strict.injective (hj_inj (hraw.1.symm.trans hr₀))
              subst hrr
              exact Or.inr (Or.inr (mem_singleton_iff.mpr (by rw [hraw.2.1, hraw.2.2])))
          · let F : Set BernsteinNiemytzkiCorkscrew.Space := {.neg, .pos}
            have hFfin : F.Finite := (finite_singleton _).insert _
            refine hFfin.subset fun t ht ↦ ?_
            cases t with
            | neg => exact Or.inl rfl
            | pos => exact Or.inr rfl
            | point k w =>
              obtain ⟨r, hr⟩ := ht
              have hr' := hr.symm.trans (hnm (e r))
              have hraw := congrArg (fun x : HewittBaseCondensation B ↦ x.toRaw) hr'
              simp only [HewittBaseCondensation.copy, z, RawPoint.cork.injEq] at hraw
              exact (hi ⟨r, hraw.1⟩).elim
        exact hfin.isClosed
    have hpT : p ∉ T := by
      rintro ⟨r, hr⟩
      have hr' := hr.symm.trans (hnm (e r))
      have := congrArg (fun x : HewittBaseCondensation B ↦ x.toRaw) hr'
      simp only [p, z, RawPoint.cork.injEq] at this; omega
    obtain ⟨r, hr⟩ := ((hut.comp he_strict.tendsto_atTop).eventually
      (hTcl.isOpen_compl.mem_nhds hpT)).exists
    exact hr (mem_range_self r)

end HewittBaseCondensationGeneral

/-! ### 8. Hewitt condensed comb (`TopologyByExample.HewittCondensedComb`) -/

section HewittCondensedComb

/-- `HewittCondensedComb` has the cardinality of the continuum. -/
theorem hewittCondensedComb_card_eq : #HewittCondensedComb = 𝔠 := by
  apply hewittBaseCondensation_cardinal_eq CombSpace
  calc #CombSpace ≤ #(ℝ × ℝ) := Cardinal.mk_subtype_le _
    _ = 𝔠 := by
      rw [Cardinal.mk_prod, Cardinal.mk_real]
      simp only [Cardinal.lift_uzero]
      exact Cardinal.mul_eq_self Cardinal.aleph0_le_continuum

/-- `HewittCondensedComb` is sequential. -/
theorem hewittCondensedComb_sequentialSpace : SequentialSpace HewittCondensedComb :=
  hewittBaseCondensation_sequentialSpace CombSpace

/-- `HewittCondensedComb` is not Fréchet–Urysohn. -/
theorem hewittCondensedComb_not_frechetUrysohnSpace :
    ¬FrechetUrysohnSpace HewittCondensedComb :=
  hewittBaseCondensation_not_frechetUrysohnSpace CombSpace

/-- `HewittCondensedComb` is not countably paracompact. -/
theorem hewittCondensedComb_not_countablyParacompactSpace :
    ¬CountablyParacompactSpace HewittCondensedComb :=
  hewittBaseCondensation_not_countablyParacompactSpace CombSpace

/-- `HewittCondensedComb` is not metacompact. -/
theorem hewittCondensedComb_not_metacompactSpace : ¬MetacompactSpace HewittCondensedComb :=
  hewittBaseCondensation_not_metacompactSpace CombSpace

/-- `HewittCondensedComb` is not limit-point compact. -/
theorem hewittCondensedComb_not_limitPointCompact :
    ¬(∀ s : Set HewittCondensedComb, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  hewittBaseCondensation_not_limitPointCompact CombSpace

/-- `HewittCondensedComb` does not satisfy the countable chain condition. -/
theorem hewittCondensedComb_not_ccc :
    ¬∀ S : Set (Set HewittCondensedComb),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  hewittBaseCondensation_not_ccc CombSpace

/-- `HewittCondensedComb` has no countable dispersion set. -/
theorem hewittCondensedComb_not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet HewittCondensedComb :=
  hewittBaseCondensation_not_hasCountableDispersionSet CombSpace

/-- `HewittCondensedComb` is meagre (not of second category). -/
theorem hewittCondensedComb_not_secondCategory :
    ¬¬IsMeagre (univ : Set HewittCondensedComb) :=
  hewittBaseCondensation_not_secondCategory CombSpace

end HewittCondensedComb

/-! ### 9. Hewitt condensed Bernstein cone (`TopologyByExample.HewittCondensedBernsteinCone`) -/

section HewittCondensedBernsteinCone

/-- `HewittCondensedBernsteinCone` has the cardinality of the continuum. -/
theorem hewittCondensedBernsteinCone_card_eq : #HewittCondensedBernsteinCone = 𝔠 := by
  apply hewittBaseCondensation_cardinal_eq (UniformCone BernsteinPlane.carrier)
  have hB : #BernsteinPlane.carrier ≤ 𝔠 := by
    calc #BernsteinPlane.carrier ≤ #(ℝ × ℝ) := Cardinal.mk_subtype_le _
      _ = 𝔠 := by
        rw [Cardinal.mk_prod, Cardinal.mk_real]; simp only [Cardinal.lift_uzero]
        exact Cardinal.mul_eq_self Cardinal.aleph0_le_continuum
  have hH : #ConeHeight ≤ 𝔠 := by
    calc #ConeHeight ≤ #ℝ := Cardinal.mk_subtype_le _
      _ = 𝔠 := Cardinal.mk_real
  have hcone : #(UniformCone BernsteinPlane.carrier) ≤ 𝔠 := by
    change #(Option (BernsteinPlane.carrier × ConeHeight)) ≤ 𝔠
    rw [Cardinal.mk_option, Cardinal.mk_prod]
    simp only [Cardinal.lift_uzero]
    calc #BernsteinPlane.carrier * #ConeHeight + 1
        ≤ 𝔠 * 𝔠 + 1 := add_le_add_left (mul_le_mul' hB hH) 1
      _ = 𝔠 + 1 := by rw [Cardinal.mul_eq_self Cardinal.aleph0_le_continuum]
      _ = 𝔠 := Cardinal.add_one_eq Cardinal.aleph0_le_continuum
  exact hcone

/-- `HewittCondensedBernsteinCone` is sequential. -/
theorem hewittCondensedBernsteinCone_sequentialSpace :
    SequentialSpace HewittCondensedBernsteinCone := by
  have : FirstCountableTopology BernsteinPlane.carrier := inferInstance
  have : FirstCountableTopology (UniformCone BernsteinPlane.carrier) := by
    constructor
    intro x
    rcases eq_or_ne x UniformCone.apex with rfl | hx
    · refine Filter.HasCountableBasis.isCountablyGenerated
        (p := fun _ : ℕ ↦ True)
        (s := fun n : ℕ ↦ {z : UniformCone BernsteinPlane.carrier |
            UniformCone.height z < 1 / ((n : ℝ) + 1)})
        ⟨⟨?_⟩, to_countable _⟩
      intro s
      rw [mem_nhds_iff]
      constructor
      · rintro ⟨U, hUs, hUo, haU⟩
        obtain ⟨ε, hε, hstrip⟩ := (UniformCone.isOpen_iff U).mp hUo |>.2 haU
        obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
        refine ⟨n, trivial, fun z hz ↦ hUs ?_⟩
        cases z with
        | none => exact haU
        | some p => exact hstrip p (lt_trans hz hn)
      · rintro ⟨n, -, hsub⟩
        refine ⟨_, hsub, isOpen_lt UniformCone.continuous_height continuous_const,
          by change (0 : ℝ) < 1 / ((n : ℝ) + 1); positivity⟩
    · cases x with
      | none => exact (hx rfl).elim
      | some p =>
        change (𝓝 (UniformCone.of p)).IsCountablyGenerated
        rw [← UniformCone.isOpenEmbedding_of.map_nhds_eq p]
        exact inferInstance
  exact hewittBaseCondensation_sequentialSpace (UniformCone BernsteinPlane.carrier)

/-- `HewittCondensedBernsteinCone` is not Fréchet–Urysohn. -/
theorem hewittCondensedBernsteinCone_not_frechetUrysohnSpace :
    ¬FrechetUrysohnSpace HewittCondensedBernsteinCone :=
  hewittBaseCondensation_not_frechetUrysohnSpace (UniformCone BernsteinPlane.carrier)

/-- `HewittCondensedBernsteinCone` is not countably paracompact. -/
theorem hewittCondensedBernsteinCone_not_countablyParacompactSpace :
    ¬CountablyParacompactSpace HewittCondensedBernsteinCone :=
  hewittBaseCondensation_not_countablyParacompactSpace (UniformCone BernsteinPlane.carrier)

/-- `HewittCondensedBernsteinCone` is not metacompact. -/
theorem hewittCondensedBernsteinCone_not_metacompactSpace :
    ¬MetacompactSpace HewittCondensedBernsteinCone :=
  hewittBaseCondensation_not_metacompactSpace (UniformCone BernsteinPlane.carrier)

/-- `HewittCondensedBernsteinCone` is not limit-point compact. -/
theorem hewittCondensedBernsteinCone_not_limitPointCompact :
    ¬(∀ s : Set HewittCondensedBernsteinCone, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  hewittBaseCondensation_not_limitPointCompact (UniformCone BernsteinPlane.carrier)

/-- `HewittCondensedBernsteinCone` does not satisfy the countable chain condition. -/
theorem hewittCondensedBernsteinCone_not_ccc :
    ¬∀ S : Set (Set HewittCondensedBernsteinCone),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  hewittBaseCondensation_not_ccc (UniformCone BernsteinPlane.carrier)

/-- `HewittCondensedBernsteinCone` has no countable dispersion set. -/
theorem hewittCondensedBernsteinCone_not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet HewittCondensedBernsteinCone :=
  hewittBaseCondensation_not_hasCountableDispersionSet (UniformCone BernsteinPlane.carrier)

/-- `HewittCondensedBernsteinCone` is meagre (not of second category). -/
theorem hewittCondensedBernsteinCone_not_secondCategory :
    ¬¬IsMeagre (univ : Set HewittCondensedBernsteinCone) :=
  hewittBaseCondensation_not_secondCategory (UniformCone BernsteinPlane.carrier)

end HewittCondensedBernsteinCone

/-! ### 10. `HewittCondensedBernsteinNiemytzki.Space` -/

section HewittCondensedBernsteinNiemytzki

open BernsteinNiemytzkiCorkscrew (gluing)

/-- `HewittCondensedBernsteinNiemytzki.Space` has cardinality `𝔠`. -/
theorem hewittCondensedBernsteinNiemytzki_card_eq :
    #HewittCondensedBernsteinNiemytzki.Space = 𝔠 := by
  let e : HewittCondensedBernsteinNiemytzki.Space ≃ HewittCondensedBernsteinNiemytzki.Point :=
    ⟨fun x ↦ x.toPoint, fun p ↦ ⟨p⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [Cardinal.mk_congr e, HewittCondensedBernsteinNiemytzki.cardinal_point]

/-- `HewittCondensedBernsteinNiemytzki.Space` is sequential. -/
theorem hewittCondensedBernsteinNiemytzki_sequentialSpace :
    SequentialSpace HewittCondensedBernsteinNiemytzki.Space := by
  have : SequentialSpace BernsteinNiemytzkiCorkscrew.Space :=
    sequentialSpace_doubleJones gluing
  refine ⟨fun s hs ↦ ?_⟩
  rw [HewittCondensedBernsteinNiemytzki.isClosed_iff]
  intro i
  exact (hs.preimage (HewittCondensedBernsteinNiemytzki.continuous_copy i).seqContinuous).isClosed

private theorem hewittCondensedBernsteinNiemytzki_tendsto_pos (j : ℝ) :
    Tendsto (fun n : ℕ ↦ HewittCondensedBernsteinNiemytzki.copy
      HewittCondensedBernsteinNiemytzki.pairs j
      (.point ((n : ℤ) + 2) (Niemytzki.ofPlane (0, 2)))) atTop
      (𝓝 (HewittCondensedBernsteinNiemytzki.copy
        HewittCondensedBernsteinNiemytzki.pairs j .pos)) := by
  let y₀ : Niemytzki := Niemytzki.ofPlane (0, 2)
  have hslot_y0 : ∀ m : ℤ, gluing.slot m y₀ = m := fun m ↦
    HewittCondensedBernsteinNiemytzki.slot_of_pos_snd m
      (by simp only [Nat.ofNat_nonneg, Niemytzki.toPlane_ofPlane, Nat.ofNat_pos, y₀])
  have h1 : Tendsto (fun n : ℕ ↦ (DoubleJones.Space.point ((n : ℤ) + 2) y₀ :
      BernsteinNiemytzkiCorkscrew.Space)) atTop (𝓝 .pos) := by
    rw [tendsto_nhds]
    intro W hWo hposW
    have hraw : IsOpen (gluing.quotient ⁻¹' W) := isOpen_coinduced.mp hWo
    obtain ⟨N, hN⟩ := (DoubleJones.Raw.isOpen_iff.mp hraw).2.2 hposW
    refine eventually_atTop.mpr ⟨(max N 0).toNat, fun n hn ↦ ?_⟩
    have hmem := hN ((n : ℤ) + 2) (by omega) y₀
    change DoubleJones.Space.point (gluing.slot ((n : ℤ) + 2) y₀) y₀ ∈ W at hmem
    rwa [hslot_y0] at hmem
  exact ((HewittCondensedBernsteinNiemytzki.continuous_copy j).tendsto .pos).comp h1

/-- `HewittCondensedBernsteinNiemytzki.Space` is not Fréchet–Urysohn. -/
theorem hewittCondensedBernsteinNiemytzki_not_frechetUrysohnSpace :
    ¬FrechetUrysohnSpace HewittCondensedBernsteinNiemytzki.Space := by
  intro hfu
  let y₀ : Niemytzki := Niemytzki.ofPlane (0, 2)
  let p : HewittCondensedBernsteinNiemytzki.Space := ⟨⟨0, 0, y₀⟩⟩
  let i₀ : ℝ := HewittCondensedBernsteinNiemytzki.pairs.symm (p.toPoint, p.toPoint)
  have hi₀_pos : HewittCondensedBernsteinNiemytzki.copy
      HewittCondensedBernsteinNiemytzki.pairs i₀ .pos = p :=
    HewittCondensedBernsteinNiemytzki.Condensed.ext
      (by simp only [HewittCondensedBernsteinNiemytzki.copy, Equiv.apply_symm_apply, i₀])
  let y : ℕ → HewittCondensedBernsteinNiemytzki.Space := fun n ↦ ⟨⟨i₀, (n : ℤ) + 2, y₀⟩⟩
  have hy_tendsto : Tendsto y atTop (𝓝 p) :=
    hi₀_pos ▸ hewittCondensedBernsteinNiemytzki_tendsto_pos i₀
  have hy_inj : Function.Injective y := fun a b h ↦ by
    have := congrArg (fun x : HewittCondensedBernsteinNiemytzki.Space ↦ x.toPoint.level) h
    dsimp only [y] at this; omega
  let j : ℕ → ℝ := fun n ↦
    HewittCondensedBernsteinNiemytzki.pairs.symm ((y n).toPoint, (y n).toPoint)
  have hj_inj : Function.Injective j := fun a b h ↦
    hy_inj (HewittCondensedBernsteinNiemytzki.Condensed.ext
      (congrArg Prod.fst (HewittCondensedBernsteinNiemytzki.pairs.symm.injective h)))
  have hj_pos : ∀ n, HewittCondensedBernsteinNiemytzki.copy
      HewittCondensedBernsteinNiemytzki.pairs (j n) .pos = y n :=
    fun n ↦ HewittCondensedBernsteinNiemytzki.Condensed.ext
      (by simp only [HewittCondensedBernsteinNiemytzki.copy, Equiv.apply_symm_apply, j])
  have hj_ne_i₀ : ∀ n, j n ≠ i₀ := fun n h ↦ by
    have h1 := congrArg (fun q : HewittCondensedBernsteinNiemytzki.Point × _ ↦ q.1.level)
      (HewittCondensedBernsteinNiemytzki.pairs.symm.injective h)
    simp only [y, p] at h1; omega
  let z : ℕ → ℕ → HewittCondensedBernsteinNiemytzki.Space :=
    fun n m ↦ ⟨⟨j n, (m : ℤ) + 2, y₀⟩⟩
  have hz_tendsto : ∀ n, Tendsto (z n) atTop (𝓝 (y n)) :=
    fun n ↦ hj_pos n ▸ hewittCondensedBernsteinNiemytzki_tendsto_pos (j n)
  let A : Set HewittCondensedBernsteinNiemytzki.Space := {x | ∃ n m, x = z n m}
  have hpA : p ∈ closure A := by
    have hyA : ∀ n, y n ∈ closure A := fun n ↦
      mem_closure_of_tendsto (hz_tendsto n) (Eventually.of_forall fun m ↦ ⟨n, m, rfl⟩)
    exact closure_minimal (by rintro _ ⟨n, rfl⟩; exact hyA n) isClosed_closure
      (mem_closure_of_tendsto hy_tendsto (Eventually.of_forall fun n ↦ mem_range_self n))
  obtain ⟨u, huA, hut⟩ := hfu.closure_subset_seqClosure A hpA
  choose n m hnm using huA
  by_cases hbdd : BddAbove (range n)
  · obtain ⟨N, hN⟩ := hbdd
    let F : Set HewittCondensedBernsteinNiemytzki.Space :=
      {x | (∃ a ≤ N, ∃ b, x = z a b) ∨ (∃ a ≤ N, x = y a)}
    have hFcl : IsClosed F := by
      rw [HewittCondensedBernsteinNiemytzki.isClosed_iff]
      intro i
      by_cases hi : ∃ a ≤ N, i = j a
      · obtain ⟨a, haN, rfl⟩ := hi
        have hpre_eq : HewittCondensedBernsteinNiemytzki.copy
            HewittCondensedBernsteinNiemytzki.pairs (j a) ⁻¹' F =
            {.neg, .pos} ∪ range (fun b : ℕ ↦ (DoubleJones.Space.point ((b : ℤ) + 2) y₀ :
              BernsteinNiemytzkiCorkscrew.Space)) := by
          ext t
          cases t with
          | neg =>
            simp only [mem_preimage, mem_union, mem_insert_iff, mem_singleton_iff, true_or,
              iff_true]
            right; exact ⟨a, haN, HewittCondensedBernsteinNiemytzki.Condensed.ext
              (by simp only [HewittCondensedBernsteinNiemytzki.copy, Equiv.apply_symm_apply, j])⟩
          | pos =>
            simp only [mem_preimage, mem_union, mem_insert_iff, mem_singleton_iff, or_true,
              true_or, iff_true]
            right; exact ⟨a, haN, hj_pos a⟩
          | point k w =>
            simp only [mem_preimage, mem_union, mem_insert_iff, mem_singleton_iff, mem_range]
            constructor
            · rintro (⟨a', _, b, h⟩ | ⟨a', _, h⟩)
              · have h1 := congrArg (fun x : HewittCondensedBernsteinNiemytzki.Space ↦ x.toPoint) h
                simp only [HewittCondensedBernsteinNiemytzki.copy, z,
                  HewittCondensedBernsteinNiemytzki.Point.mk.injEq] at h1
                exact Or.inr ⟨b, by rw [h1.2.1, h1.2.2]⟩
              · have h1 := congrArg (fun x : HewittCondensedBernsteinNiemytzki.Space ↦
                  x.toPoint.index) h
                exact (hj_ne_i₀ a h1).elim
            · rintro ((h | h) | ⟨b, hb⟩)
              · cases h
              · cases h
              · left; exact ⟨a, haN, b, by cases hb; rfl⟩
        rw [hpre_eq, ← isOpen_compl_iff]
        apply isOpen_coinduced.mpr
        rw [DoubleJones.Raw.isOpen_iff]
        refine ⟨fun k ↦ ?_, fun h ↦ (h (Or.inl (Or.inl rfl))).elim,
          fun h ↦ (h (Or.inl (Or.inr rfl))).elim⟩
        have hfin : {w : Niemytzki | gluing.quotient (.layer k w) ∈
            {.neg, .pos} ∪ range (fun b : ℕ ↦ (DoubleJones.Space.point ((b : ℤ) + 2) y₀ :
              BernsteinNiemytzkiCorkscrew.Space))} ⊆ {y₀} := by
          intro w hw
          rcases hw with (h | h) | ⟨b, hb⟩
          · cases h
          · cases h
          · exact mem_singleton_iff.mpr (DoubleJones.Space.point.inj hb).2.symm
        exact ((finite_singleton y₀).subset hfin).isClosed.isOpen_compl
      · have hfin : (HewittCondensedBernsteinNiemytzki.copy
            HewittCondensedBernsteinNiemytzki.pairs i ⁻¹' F).Finite := by
          let finSet : Set BernsteinNiemytzkiCorkscrew.Space :=
            {.neg, .pos} ∪ (fun a : ℕ ↦ (DoubleJones.Space.point ((a : ℤ) + 2) y₀ :
              BernsteinNiemytzkiCorkscrew.Space)) '' Iic N
          have hfs : finSet.Finite :=
            ((finite_singleton _).insert _).union ((finite_Iic N).image _)
          refine hfs.subset fun t ht ↦ ?_
          cases t with
          | neg => exact Or.inl (Or.inl rfl)
          | pos => exact Or.inl (Or.inr rfl)
          | point k w =>
            rcases ht with ⟨a, haN, b, h⟩ | ⟨a, haN, h⟩
            · have h1 := congrArg (fun x : HewittCondensedBernsteinNiemytzki.Space ↦
                x.toPoint.index) h
              exact (hi ⟨a, haN, h1⟩).elim
            · have h1 := congrArg (fun x : HewittCondensedBernsteinNiemytzki.Space ↦ x.toPoint) h
              simp only [HewittCondensedBernsteinNiemytzki.copy, y,
                HewittCondensedBernsteinNiemytzki.Point.mk.injEq] at h1
              exact Or.inr ⟨a, haN, by rw [h1.2.1, h1.2.2]⟩
        exact hfin.isClosed
    have hpF : p ∈ F := hFcl.mem_of_tendsto hut (Eventually.of_forall fun k ↦
      Or.inl ⟨n k, hN (mem_range_self k), m k, hnm k⟩)
    rcases hpF with ⟨a, _, b, h⟩ | ⟨a, _, h⟩
    · have := congrArg (fun x : HewittCondensedBernsteinNiemytzki.Space ↦ x.toPoint.level) h
      simp only [p, z] at this; omega
    · have := congrArg (fun x : HewittCondensedBernsteinNiemytzki.Space ↦ x.toPoint.level) h
      simp only [p, y] at this; omega
  · have hinf_n : ∀ K : ℕ, ∃ k, K < n k := by
      intro K; by_contra h; push Not at h
      exact hbdd ⟨K, by rintro _ ⟨k, rfl⟩; exact h k⟩
    have hstep : ∀ prev : ℕ, ∃ k, prev < k ∧ n prev < n k := by
      intro prev
      let M := Finset.sup (Finset.range (prev + 1)) n
      obtain ⟨k, hk⟩ := hinf_n M
      have hkp : prev < k := by
        by_contra hle; push Not at hle
        exact lt_irrefl _ (lt_of_lt_of_le hk (Finset.le_sup (Finset.mem_range.mpr (by omega))))
      have hnp : n prev < n k :=
        lt_of_le_of_lt (Finset.le_sup (Finset.mem_range.mpr (Nat.lt_succ_self prev))) hk
      exact ⟨k, hkp, hnp⟩
    let e : ℕ → ℕ := Nat.rec 0 fun _ prev ↦ Classical.choose (hstep prev)
    have he_spec : ∀ r, e r < e (r + 1) ∧ n (e r) < n (e (r + 1)) :=
      fun r ↦ Classical.choose_spec (hstep (e r))
    have he_strict : StrictMono e := strictMono_nat_of_lt_succ fun r ↦ (he_spec r).1
    have hne_strict : StrictMono (n ∘ e) := strictMono_nat_of_lt_succ fun r ↦ (he_spec r).2
    let T : Set HewittCondensedBernsteinNiemytzki.Space := range (u ∘ e)
    have hTcl : IsClosed T := by
      rw [HewittCondensedBernsteinNiemytzki.isClosed_iff]
      intro i
      by_cases hi : ∃ r₀, i = j (n (e r₀))
      · obtain ⟨r₀, hr₀⟩ := hi
        refine (show ({DoubleJones.Space.neg, .pos,
            .point ((m (e r₀) : ℤ) + 2) y₀} : Set BernsteinNiemytzkiCorkscrew.Space).Finite by
          simp only [finite_insert, finite_singleton]).subset (fun t ht ↦ ?_) |>.isClosed
        cases t with
        | neg => exact Or.inl rfl
        | pos => exact Or.inr (Or.inl rfl)
        | point k w =>
          obtain ⟨r, hr⟩ := ht
          have h1 := congrArg (fun x : HewittCondensedBernsteinNiemytzki.Space ↦ x.toPoint)
            (hr.symm.trans (hnm (e r)))
          simp only [HewittCondensedBernsteinNiemytzki.copy, z,
            HewittCondensedBernsteinNiemytzki.Point.mk.injEq] at h1
          have hrr : r = r₀ := hne_strict.injective (hj_inj (h1.1.symm.trans hr₀))
          subst hrr
          exact Or.inr (Or.inr (mem_singleton_iff.mpr (by rw [h1.2.1, h1.2.2])))
      · refine (show ({DoubleJones.Space.neg, .pos} :
            Set BernsteinNiemytzkiCorkscrew.Space).Finite by simp).subset
          (fun t ht ↦ ?_) |>.isClosed
        cases t with
        | neg => exact Or.inl rfl
        | pos => exact Or.inr rfl
        | point k w =>
          obtain ⟨r, hr⟩ := ht
          have h1 := congrArg (fun x : HewittCondensedBernsteinNiemytzki.Space ↦
            x.toPoint.index) (hr.symm.trans (hnm (e r)))
          exact (hi ⟨r, h1⟩).elim
    have hpT : p ∈ T := hTcl.mem_of_tendsto (hut.comp he_strict.tendsto_atTop)
      (Eventually.of_forall fun r ↦ mem_range_self r)
    obtain ⟨r, hr⟩ := hpT
    have h1 := congrArg (fun x : HewittCondensedBernsteinNiemytzki.Space ↦ x.toPoint.level)
      ((hnm (e r)).symm.trans hr)
    simp only [p, z] at h1; omega

/-- `HewittCondensedBernsteinNiemytzki.Space` is not countably paracompact. -/
theorem hewittCondensedBernsteinNiemytzki_not_countablyParacompactSpace :
    ¬CountablyParacompactSpace HewittCondensedBernsteinNiemytzki.Space :=
  not_countablyParacompactSpace_of_isClosedEmbedding
    (HewittCondensedBernsteinNiemytzki.closedEmbedding_chart 0 0)
    Niemytzki.not_countablyParacompactSpace

/-- `HewittCondensedBernsteinNiemytzki.Space` is not metacompact. -/
theorem hewittCondensedBernsteinNiemytzki_not_metacompactSpace :
    ¬MetacompactSpace HewittCondensedBernsteinNiemytzki.Space :=
  not_metacompactSpace_of_isClosedEmbedding
    (HewittCondensedBernsteinNiemytzki.closedEmbedding_chart 0 0)
    niemytzki_not_metacompactSpace

/-- `HewittCondensedBernsteinNiemytzki.Space` is not limit-point compact. -/
theorem hewittCondensedBernsteinNiemytzki_not_limitPointCompact :
    ¬(∀ s : Set HewittCondensedBernsteinNiemytzki.Space, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  intro hlpc
  let f : ℕ → HewittCondensedBernsteinNiemytzki.Space :=
    fun n ↦ ⟨⟨(n : ℝ), 0, Niemytzki.ofPlane (0, 2)⟩⟩
  have hf_inj : Function.Injective f := fun a b h ↦ by
    have := congrArg (fun x : HewittCondensedBernsteinNiemytzki.Space ↦ x.toPoint.index) h
    exact Nat.cast_injective this
  have hcl : ∀ T : Set ℕ, IsClosed (f '' T) := by
    intro T
    rw [HewittCondensedBernsteinNiemytzki.isClosed_iff]
    intro i
    refine (show ({DoubleJones.Space.neg, .pos,
        .point 0 (Niemytzki.ofPlane (0, 2))} : Set BernsteinNiemytzkiCorkscrew.Space).Finite by
      simp only [finite_insert, finite_singleton]).subset (fun t ht ↦ ?_) |>.isClosed
    cases t with
    | neg => exact Or.inl rfl
    | pos => exact Or.inr (Or.inl rfl)
    | point k y =>
      obtain ⟨n, -, hn⟩ := ht
      have h1 := congrArg (fun x : HewittCondensedBernsteinNiemytzki.Space ↦ x.toPoint) hn
      simp only [f, HewittCondensedBernsteinNiemytzki.copy,
        HewittCondensedBernsteinNiemytzki.Point.mk.injEq] at h1
      exact Or.inr (Or.inr (mem_singleton_iff.mpr (by rw [h1.2.1, h1.2.2])))
  obtain ⟨x, hx⟩ := hlpc (range f) (Set.infinite_range_of_injective hf_inj)
  have hxcl : x ∈ closure (range f) := by
    rw [mem_closure_iff_nhds]
    intro U hU
    obtain ⟨y, ⟨hyU, hyf⟩, _⟩ := accPt_iff_nhds.mp hx U hU
    exact ⟨y, hyU, hyf⟩
  rw [← image_univ, (hcl univ).closure_eq, image_univ] at hxcl
  obtain ⟨n, rfl⟩ := hxcl
  have hne : f n ∉ f '' ({n}ᶜ : Set ℕ) := by
    rintro ⟨m, hm, hmn⟩; exact hm (hf_inj hmn)
  have hopen : IsOpen ((f '' ({n}ᶜ : Set ℕ))ᶜ) := (hcl _).isOpen_compl
  obtain ⟨y, ⟨hy1, hy2⟩, hyne⟩ := accPt_iff_nhds.mp hx _ (hopen.mem_nhds hne)
  obtain ⟨m, rfl⟩ := hy2
  exact hy1 ⟨m, fun h ↦ hyne (congrArg f h), rfl⟩

/-- `HewittCondensedBernsteinNiemytzki.Space` does not satisfy the countable chain condition. -/
theorem hewittCondensedBernsteinNiemytzki_not_ccc :
    ¬∀ S : Set (Set HewittCondensedBernsteinNiemytzki.Space),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro hccc
  let B₀ : Set Niemytzki := {y | dist y.toPlane (0, 2) < 1 / 2}
  have hB₀o : IsOpen B₀ := isOpen_lt (Niemytzki.continuous_toPlane.dist continuous_const)
    continuous_const
  have hB₀_pos : ∀ y ∈ B₀, 0 < y.toPlane.2 := by
    intro y hy
    change dist y.toPlane (0, 2) < 1 / 2 at hy
    rw [Prod.dist_eq] at hy
    have h2 : |y.toPlane.2 - 2| < 1 / 2 := by
      simpa only [one_div, Real.dist_eq] using lt_of_le_of_lt (le_max_right _ _) hy
    rw [abs_lt] at h2; linarith
  let S₀ : ℝ → ℝ → Set BernsteinNiemytzkiCorkscrew.Space := fun r i ↦
    if i = r then {t | match t with
      | .neg => False | .pos => False | .point m y => m = 0 ∧ y ∈ B₀} else ∅
  let T : ℝ → Bool → Set BernsteinNiemytzkiCorkscrew.Space := fun _ b ↦
    match b with
    | false => {t | match t with | .neg => True | .pos => False | .point m _ => m ≤ -2}
    | true => {t | match t with | .neg => False | .pos => True | .point m _ => 2 ≤ m}
  let U : ℝ → Set HewittCondensedBernsteinNiemytzki.Space :=
    fun r ↦ HewittCondensedBernsteinNiemytzki.grow HewittCondensedBernsteinNiemytzki.pairs (S₀ r) T
  have hS₀_open : ∀ r i, IsOpen (S₀ r i) := by
    intro r i; dsimp only [S₀]; split_ifs
    · apply isOpen_coinduced.mpr
      rw [DoubleJones.Raw.isOpen_iff]
      refine ⟨fun m ↦ ?_, fun h ↦ h.elim, fun h ↦ h.elim⟩
      by_cases hm : m = 0
      · subst hm
        have heq : DoubleJones.Raw.layer 0 ⁻¹' (gluing.quotient ⁻¹'
            {t : BernsteinNiemytzkiCorkscrew.Space | match t with
              | .neg => False | .pos => False | .point m y => m = 0 ∧ y ∈ B₀}) = B₀ := by
          ext y
          simp only [Set.mem_preimage, Set.mem_ofPred_eq, DoubleJones.Data.quotient]
          exact ⟨fun ⟨_, hy⟩ ↦ hy, fun hy ↦
            ⟨HewittCondensedBernsteinNiemytzki.slot_of_pos_snd 0 (hB₀_pos y hy), hy⟩⟩
        rw [heq]; exact hB₀o
      · have heq : DoubleJones.Raw.layer m ⁻¹' (gluing.quotient ⁻¹'
            {t : BernsteinNiemytzkiCorkscrew.Space | match t with
              | .neg => False | .pos => False | .point m y => m = 0 ∧ y ∈ B₀}) = ∅ := by
          ext y
          simp only [Set.mem_preimage, Set.mem_ofPred_eq, mem_empty_iff_false, iff_false,
            DoubleJones.Data.quotient]
          rintro ⟨hslot, hy⟩
          rw [HewittCondensedBernsteinNiemytzki.slot_of_pos_snd m (hB₀_pos y hy)] at hslot
          exact hm hslot
        rw [heq]; exact isOpen_empty
    · exact isOpen_empty
  have hT_open : ∀ i b, IsOpen (T i b) := fun _ b ↦ by
    cases b
    · exact isOpen_negTail_doubleJones gluing
    · exact isOpen_posTail_doubleJones gluing
  have hS₀_notip : ∀ r i c, HewittCondensedBernsteinNiemytzki.tip c ∉ S₀ r i := by
    intro r i c; dsimp only [S₀, HewittCondensedBernsteinNiemytzki.tip]
    split_ifs <;> cases c <;> simp
  have hT_tip : ∀ i b c, HewittCondensedBernsteinNiemytzki.tip c ∈ T i b ↔ c = b := by
    intro i b c; cases b <;> cases c <;> simp [T, HewittCondensedBernsteinNiemytzki.tip]
  have hU_open : ∀ r, IsOpen (U r) := fun r ↦
    HewittCondensedBernsteinNiemytzki.isOpen_grow (hS₀_notip r) hT_tip (hS₀_open r) hT_open
  have hU_mem : ∀ r : ℝ, (⟨⟨r, 0, Niemytzki.ofPlane (0, 2)⟩⟩ :
      HewittCondensedBernsteinNiemytzki.Space) ∈ U r := fun r ↦ by
    apply HewittCondensedBernsteinNiemytzki.Reached.seed
    simp only [one_div, mem_ofPred_eq, ↓reduceIte, HewittCondensedBernsteinNiemytzki.ordinary,
        Nat.ofNat_nonneg, Niemytzki.toPlane_ofPlane, dist_self, inv_pos, Nat.ofNat_pos, and_self,
        S₀, B₀]
  have hU_disj : ∀ r s : ℝ, r ≠ s → Disjoint (U r) (U s) := by
    intro r s hrs
    rw [Set.disjoint_left]
    intro x hxr hxs
    have hsub : U r ⊆ (U s)ᶜ := by
      apply HewittCondensedBernsteinNiemytzki.grow_subset
      · intro z hz hzs
        change HewittCondensedBernsteinNiemytzki.ordinary z.toPoint ∈
          HewittCondensedBernsteinNiemytzki.copy HewittCondensedBernsteinNiemytzki.pairs
            z.toPoint.index ⁻¹' U s at hzs
        rw [HewittCondensedBernsteinNiemytzki.preimage_grow (hS₀_notip s) hT_tip] at hzs
        dsimp only [S₀] at hz
        split_ifs at hz with hi
        · rcases hzs with hs1 | hs2
          · dsimp only [S₀] at hs1
            split_ifs at hs1 with hi2
            · exact hrs (hi.symm.trans hi2)
            · exact hs1
          · obtain ⟨c, -, htc⟩ := mem_iUnion₂.mp hs2
            cases c <;> (simp only [T, HewittCondensedBernsteinNiemytzki.ordinary,
              Set.mem_ofPred_eq] at htc hz; omega)
        · exact hz
      · intro z b hnot hz hzs
        change HewittCondensedBernsteinNiemytzki.ordinary z.toPoint ∈
          HewittCondensedBernsteinNiemytzki.copy HewittCondensedBernsteinNiemytzki.pairs
            z.toPoint.index ⁻¹' U s at hzs
        rw [HewittCondensedBernsteinNiemytzki.preimage_grow (hS₀_notip s) hT_tip] at hzs
        rcases hzs with hs1 | hs2
        · dsimp only [S₀] at hs1
          split_ifs at hs1
          · cases b <;> (simp only [T, HewittCondensedBernsteinNiemytzki.ordinary,
              Set.mem_ofPred_eq] at hz hs1; omega)
          · exact hs1
        · obtain ⟨c, hc, htc⟩ := mem_iUnion₂.mp hs2
          cases b <;> cases c
          · exact hnot hc
          · simp only [T, HewittCondensedBernsteinNiemytzki.ordinary,
              Set.mem_ofPred_eq] at hz htc; omega
          · simp only [T, HewittCondensedBernsteinNiemytzki.ordinary,
              Set.mem_ofPred_eq] at hz htc; omega
          · exact hnot hc
    exact hsub hxr hxs
  have hU_inj : Function.Injective U := fun r s h ↦ by
    by_contra hrs
    exact Set.disjoint_left.mp (hU_disj r s hrs) (hU_mem r) (h ▸ hU_mem r)
  have hc : (range U).Countable := hccc (range U)
    (by rintro _ ⟨r, rfl⟩; exact ⟨hU_open r, _, hU_mem r⟩)
    (by rintro _ ⟨r, rfl⟩ _ ⟨s, rfl⟩ hne; exact hU_disj r s fun h ↦ hne (congrArg U h))
  exact not_countable (α := ℝ) (countable_univ_iff.mp
    (countable_of_injective_of_countable_image hU_inj.injOn (by simpa only [image_univ] using hc)))

/-- `HewittCondensedBernsteinNiemytzki.Space` has no countable dispersion set. -/
theorem hewittCondensedBernsteinNiemytzki_not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet HewittCondensedBernsteinNiemytzki.Space := by
  rintro ⟨S, hSc, htd⟩
  have hex : ∃ r : ℝ, ∀ y : Niemytzki,
      HewittCondensedBernsteinNiemytzki.copy HewittCondensedBernsteinNiemytzki.pairs r
        (gluing.chart 0 y) ∉ S := by
    by_contra hall; push Not at hall
    have hsub : (univ : Set ℝ) ⊆ (fun x : HewittCondensedBernsteinNiemytzki.Space ↦
        x.toPoint.index) '' S := by
      intro r _
      obtain ⟨y, hy⟩ := hall r
      exact ⟨_, hy, rfl⟩
    exact not_countable (α := ℝ) (countable_univ_iff.mp ((hSc.image _).mono hsub))
  obtain ⟨r, hr⟩ := hex
  have hchart := HewittCondensedBernsteinNiemytzki.closedEmbedding_chart
    (attach := HewittCondensedBernsteinNiemytzki.pairs) r 0
  have hss := htd (range (HewittCondensedBernsteinNiemytzki.copy
      HewittCondensedBernsteinNiemytzki.pairs r ∘ gluing.chart 0))
    (by rintro _ ⟨y, rfl⟩; exact hr y)
    (by
      rw [← image_univ]
      have : PreconnectedSpace Niemytzki := inferInstance
      exact isPreconnected_univ.image _ hchart.continuous.continuousOn)
  have heq := hss ⟨Niemytzki.axisPt 0, rfl⟩ ⟨Niemytzki.axisPt 1, rfl⟩
  have h01 := BernsteinNiemytzkiCorkscrew.axisPt_injective (hchart.injective heq)
  norm_num at h01

/-- `HewittCondensedBernsteinNiemytzki.Space` is meagre (not of second category). -/
theorem hewittCondensedBernsteinNiemytzki_not_secondCategory :
    ¬¬IsMeagre (univ : Set HewittCondensedBernsteinNiemytzki.Space) := by
  intro hnot
  apply hnot
  rw [isMeagre_iff_countable_union_isNowhereDense]
  refine ⟨range (fun n : ℤ ↦ range (HewittCondensedBernsteinNiemytzki.bandMap
      HewittCondensedBernsteinNiemytzki.pairs n)), ?_, countable_range _, ?_⟩
  · rintro _ ⟨n, rfl⟩
    rw [IsNowhereDense,
      (HewittCondensedBernsteinNiemytzki.closedEmbedding_bandMap n).isClosed_range.closure_eq]
    apply eq_empty_iff_forall_notMem.mpr
    intro z hz
    let j : ℝ := HewittCondensedBernsteinNiemytzki.pairs.symm (z.toPoint, z.toPoint)
    have hjpos : HewittCondensedBernsteinNiemytzki.copy
        HewittCondensedBernsteinNiemytzki.pairs j .pos = z :=
      HewittCondensedBernsteinNiemytzki.Condensed.ext
        (by simp only [HewittCondensedBernsteinNiemytzki.copy, Equiv.apply_symm_apply, j])
    have hopen : IsOpen (gluing.quotient ⁻¹'
        (HewittCondensedBernsteinNiemytzki.copy HewittCondensedBernsteinNiemytzki.pairs j ⁻¹'
          interior (range (HewittCondensedBernsteinNiemytzki.bandMap
            HewittCondensedBernsteinNiemytzki.pairs n)))) :=
      isOpen_coinduced.mp
        (isOpen_interior.preimage (HewittCondensedBernsteinNiemytzki.continuous_copy j))
    have hpos : DoubleJones.Raw.pos ∈ gluing.quotient ⁻¹'
        (HewittCondensedBernsteinNiemytzki.copy HewittCondensedBernsteinNiemytzki.pairs j ⁻¹'
          interior (range (HewittCondensedBernsteinNiemytzki.bandMap
            HewittCondensedBernsteinNiemytzki.pairs n))) := by
      change HewittCondensedBernsteinNiemytzki.copy HewittCondensedBernsteinNiemytzki.pairs j .pos ∈
        interior (range (HewittCondensedBernsteinNiemytzki.bandMap
          HewittCondensedBernsteinNiemytzki.pairs n))
      exact hjpos.symm ▸ hz
    obtain ⟨N, hN⟩ := (DoubleJones.Raw.isOpen_iff.mp hopen).2.2 hpos
    let y₀ : Niemytzki := Niemytzki.ofPlane (0, 2)
    let m : ℤ := max N (max n (-n) + 3)
    have hmem : HewittCondensedBernsteinNiemytzki.copy HewittCondensedBernsteinNiemytzki.pairs j
        (gluing.quotient (.layer m y₀)) ∈
        range (HewittCondensedBernsteinNiemytzki.bandMap
          HewittCondensedBernsteinNiemytzki.pairs n) :=
      interior_subset (hN m (le_max_left _ _) y₀)
    obtain ⟨⟨i', y'⟩, hy'⟩ := hmem
    have hslot_m : gluing.slot m y₀ = m :=
      HewittCondensedBernsteinNiemytzki.slot_of_pos_snd m
        (by simp only [Nat.ofNat_nonneg, Niemytzki.toPlane_ofPlane, Nat.ofNat_pos, y₀])
    have hlev : gluing.slot n y' = m := by
      have := congrArg (fun x : HewittCondensedBernsteinNiemytzki.Space ↦ x.toPoint.level) hy'
      simpa [HewittCondensedBernsteinNiemytzki.bandMap, HewittCondensedBernsteinNiemytzki.copy,
        DoubleJones.Data.chart, DoubleJones.Data.quotient, hslot_m] using this
    have hslot_le : gluing.slot n y' ≤ max n (-n) + 1 := by
      unfold DoubleJones.Data.slot
      split_ifs <;> omega
    omega
  · intro x _
    have hx := HewittCondensedBernsteinNiemytzki.iUnion_band
      (attach := HewittCondensedBernsteinNiemytzki.pairs) ▸ mem_univ x
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    exact mem_sUnion.mpr ⟨_, ⟨n, rfl⟩, hn⟩

end HewittCondensedBernsteinNiemytzki

/-! ### 11. `HewittCondensedLongPlank.Space` -/

section HewittCondensedLongPlank

open ConnectedLongPlankCorkscrew (Plank gluing finitePoint)

private theorem isClosedEmbedding_ordinalPlankMap :
    IsClosedEmbedding ConnectedLongPlankCorkscrew.ordinalPlankMap := by
  have hlon_inj : Function.Injective ConnectedLongPlankCorkscrew.ordinalLongitude := by
    intro a b h
    cases a using OnePoint.rec <;> cases b using OnePoint.rec
    · rfl
    · exact ((ConnectedLongPlankCorkscrew.ordinalLongitude_eq_infty_iff _).mp h.symm
        |> OnePoint.coe_ne_infty _).elim
    · exact ((ConnectedLongPlankCorkscrew.ordinalLongitude_eq_infty_iff _).mp h
        |> OnePoint.coe_ne_infty _).elim
    · exact congrArg OnePoint.some (LongRay.strictMono_ofOmegaOne.injective
        (OnePoint.coe_injective h))
  have hht_inj : Function.Injective ConnectedLongPlankCorkscrew.ordinalHeight := by
    intro a b h
    have hv := congrArg Subtype.val h
    have hf : FortSpaces.harmonicMap a = FortSpaces.harmonicMap b := by
      apply Subtype.ext; dsimp only [ConnectedLongPlankCorkscrew.ordinalHeight] at hv; linarith
    cases a using OnePoint.rec <;> cases b using OnePoint.rec
    · rfl
    · rename_i b
      have : (0 : ℝ) = 1 / ((b : ℝ) + 1) := congrArg Subtype.val hf
      have : (0 : ℝ) < 1 / ((b : ℝ) + 1) := by positivity
      linarith
    · rename_i a
      have : 1 / ((a : ℝ) + 1) = (0 : ℝ) := congrArg Subtype.val hf
      have : (0 : ℝ) < 1 / ((a : ℝ) + 1) := by positivity
      linarith
    · rename_i a b
      have h1 : (1 : ℝ) / ((a : ℝ) + 1) = 1 / ((b : ℝ) + 1) := congrArg Subtype.val hf
      have h2 : (a : ℝ) + 1 = (b : ℝ) + 1 := by field_simp at h1; linarith
      have h3 : (a : ℝ) = (b : ℝ) := by linarith
      exact congrArg OnePoint.some (Nat.cast_injective (R := ℝ) h3)
  have hprod_emb : IsClosedEmbedding (Prod.map ConnectedLongPlankCorkscrew.ordinalLongitude
      ConnectedLongPlankCorkscrew.ordinalHeight) :=
    (ConnectedLongPlankCorkscrew.continuous_ordinalLongitude.prodMap
      ConnectedLongPlankCorkscrew.continuous_ordinalHeight).isClosedEmbedding
      (hlon_inj.prodMap hht_inj)
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap
    ConnectedLongPlankCorkscrew.continuous_ordinalPlankMap
    (fun a b h ↦ Subtype.ext (hprod_emb.injective (congrArg Subtype.val h))) fun s hs ↦ ?_
  rw [isClosed_induced_iff] at hs ⊢
  obtain ⟨F, hFcl, rfl⟩ := hs
  refine ⟨Prod.map ConnectedLongPlankCorkscrew.ordinalLongitude
      ConnectedLongPlankCorkscrew.ordinalHeight '' F, hprod_emb.isClosedMap F hFcl, ?_⟩
  ext p
  constructor
  · rintro ⟨q, hqF, hq⟩
    have hne : q ≠ (OnePoint.infty, OnePoint.infty) := by
      intro hinf
      subst hinf
      exact p.property (by
        have h1 : ConnectedLongPlankCorkscrew.ordinalLongitude OnePoint.infty = OnePoint.infty :=
          (ConnectedLongPlankCorkscrew.ordinalLongitude_eq_infty_iff _).mpr rfl
        have h2 : ConnectedLongPlankCorkscrew.ordinalHeight OnePoint.infty = 1 :=
          (ConnectedLongPlankCorkscrew.ordinalHeight_eq_one_iff _).mpr rfl
        exact hq.symm.trans (Prod.ext h1 h2))
    exact ⟨⟨q, hne⟩, hqF, Subtype.ext hq⟩
  · rintro ⟨q, hqF, hq⟩
    exact ⟨q.val, hqF, congrArg Subtype.val hq⟩

private theorem closedEmbedding_deletedTychonoffPlank_longPlank :
    IsClosedEmbedding (HewittCondensedLongPlank.copy HewittCondensedLongPlank.pairs 0 ∘
      gluing.chart 0 ∘ ConnectedLongPlankCorkscrew.ordinalPlankMap) :=
  (HewittCondensedLongPlank.closedEmbedding_chart 0 0).comp isClosedEmbedding_ordinalPlankMap

/-- `HewittCondensedLongPlank.Space` has cardinality `𝔠`. -/
theorem hewittCondensedLongPlank_card_eq :
    #HewittCondensedLongPlank.Space = 𝔠 := by
  let e : HewittCondensedLongPlank.Space ≃ HewittCondensedLongPlank.Point :=
    ⟨fun x ↦ x.toPoint, fun p ↦ ⟨p⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [Cardinal.mk_congr e, HewittCondensedLongPlank.cardinal_point]

private theorem deletedTychonoffPlank_not_countablyTightSpace :
    ¬CountablyTightSpace DeletedTychonoffPlank := by
  intro hct
  let p : DeletedTychonoffPlank := DeletedTychonoffPlank.mkNat OnePoint.infty 0
  let A : Set DeletedTychonoffPlank :=
    range (fun α : OmegaOne ↦ DeletedTychonoffPlank.mkCoe α ((0 : ℕ) : OnePoint ℕ))
  have hpA : p ∈ closure A := by
    rw [mem_closure_iff]
    intro U hUo hpU
    rw [isOpen_induced_iff] at hUo
    obtain ⟨V, hVo, rfl⟩ := hUo
    rw [isOpen_prod_iff] at hVo
    obtain ⟨W₁, W₂, hW₁o, _, hp1, hp2, hsub⟩ := hVo _ _ hpU
    have hinf : (OnePoint.infty : OnePoint OmegaOne) ∈ W₁ := hp1
    have hne : (W₁ ∩ range (OnePoint.some : OmegaOne → OnePoint OmegaOne)).Nonempty :=
      (OnePoint.denseRange_coe (X := OmegaOne)).inter_open_nonempty W₁ hW₁o ⟨_, hinf⟩
    obtain ⟨_, hW₁m, α, rfl⟩ := hne
    exact ⟨DeletedTychonoffPlank.mkCoe α ((0 : ℕ) : OnePoint ℕ),
      hsub ⟨hW₁m, hp2⟩, ⟨α, rfl⟩⟩
  obtain ⟨C, hCA, hCc, hpC⟩ := hct.out A p hpA
  have hC_ord : ∃ β : OmegaOne, ∀ x ∈ C, ∀ α : OmegaOne,
      x.val.1 = OnePoint.some α → α < β := by
    let S : Set OmegaOne := {α : OmegaOne | ∃ x ∈ C, x.val.1 = OnePoint.some α}
    have hSc : S.Countable := by
      let f : DeletedTychonoffPlank → Option OmegaOne := fun x ↦ x.val.1
      have hsub : (some '' S) ⊆ f '' C := by
        rintro _ ⟨α, ⟨x, hxC, hxα⟩, rfl⟩
        exact ⟨x, hxC, hxα⟩
      exact countable_of_injective_of_countable_image (Option.some_injective OmegaOne).injOn
        ((hCc.image f).mono hsub)
    obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable hSc
    exact ⟨Order.succ β, fun x hxC α hα ↦ lt_of_le_of_lt (hβ ⟨x, hxC, hα⟩) (Order.lt_succ β)⟩
  obtain ⟨β, hβ⟩ := hC_ord
  let W : Set (OnePoint OmegaOne) := (OnePoint.some '' Icc (⊥ : OmegaOne) β)ᶜ
  have hWo : IsOpen W := by
    rw [isOpen_compl_iff]
    exact (isCompact_Icc.image OnePoint.continuous_coe).isClosed
  let U : Set DeletedTychonoffPlank := Subtype.val ⁻¹' (W ×ˢ univ)
  have hUo : IsOpen U := (hWo.prod isOpen_univ).preimage continuous_subtypeVal
  have hpU : p ∈ U := by
    change (OnePoint.infty : OnePoint OmegaOne) ∉ OnePoint.some '' Icc (⊥ : OmegaOne) β ∧ True
    refine ⟨?_, trivial⟩
    rintro ⟨α, -, h⟩
    exact OnePoint.coe_ne_infty α h
  obtain ⟨x, hxU, hxC⟩ := mem_closure_iff.mp hpC U hUo hpU
  obtain ⟨α, rfl⟩ := hCA hxC
  exact hxU.1 ⟨α, ⟨bot_le, (hβ _ hxC α rfl).le⟩, rfl⟩

/-- `HewittCondensedLongPlank.Space` is not countably tight. -/
theorem hewittCondensedLongPlank_not_countablyTightSpace :
    ¬CountablyTightSpace HewittCondensedLongPlank.Space :=
  not_countablyTightSpace_of_isInducing
    closedEmbedding_deletedTychonoffPlank_longPlank.isEmbedding.isInducing
    deletedTychonoffPlank_not_countablyTightSpace

/-- `HewittCondensedLongPlank.Space` is not countably paracompact. -/
theorem hewittCondensedLongPlank_not_countablyParacompactSpace :
    ¬CountablyParacompactSpace HewittCondensedLongPlank.Space :=
  not_countablyParacompactSpace_of_isClosedEmbedding
    closedEmbedding_deletedTychonoffPlank_longPlank
    DeletedTychonoffPlank.not_countablyParacompactSpace

/-- `HewittCondensedLongPlank.Space` is not metacompact. -/
theorem hewittCondensedLongPlank_not_metacompactSpace :
    ¬MetacompactSpace HewittCondensedLongPlank.Space :=
  not_metacompactSpace_of_isClosedEmbedding
    closedEmbedding_deletedTychonoffPlank_longPlank
    DeletedTychonoffPlank.not_metacompactSpace

/-- `HewittCondensedLongPlank.Space` is not limit-point compact. -/
theorem hewittCondensedLongPlank_not_limitPointCompact :
    ¬(∀ s : Set HewittCondensedLongPlank.Space, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  intro hlpc
  let f : ℕ → HewittCondensedLongPlank.Space := fun n ↦ ⟨⟨(n : ℝ), 0, finitePoint (⊥, 0)⟩⟩
  have hf_inj : Function.Injective f := fun a b h ↦ by
    have := congrArg (fun x : HewittCondensedLongPlank.Space ↦ x.toPoint.index) h
    exact Nat.cast_injective this
  have hcl : ∀ T : Set ℕ, IsClosed (f '' T) := by
    intro T
    rw [HewittCondensedLongPlank.isClosed_iff]
    intro i
    have hfin : (HewittCondensedLongPlank.copy HewittCondensedLongPlank.pairs i ⁻¹'
        (f '' T)).Finite := by
      refine (show ({DoubleJones.Space.neg, .pos,
          .point 0 (finitePoint (⊥, 0))} : Set ConnectedLongPlankCorkscrew.Space).Finite by
        simp only [finite_insert, finite_singleton]).subset fun t ht ↦ ?_
      cases t with
      | neg => exact Or.inl rfl
      | pos => exact Or.inr (Or.inl rfl)
      | point k y =>
        obtain ⟨n, -, hn⟩ := ht
        have h1 := congrArg (fun x : HewittCondensedLongPlank.Space ↦ x.toPoint) hn
        simp only [f, HewittCondensedLongPlank.copy,
          HewittCondensedLongPlank.Point.mk.injEq] at h1
        exact Or.inr (Or.inr (mem_singleton_iff.mpr (by rw [h1.2.1, h1.2.2])))
    exact hfin.isClosed
  obtain ⟨x, hx⟩ := hlpc (range f) (Set.infinite_range_of_injective hf_inj)
  have hxcl : x ∈ closure (range f) := by
    rw [mem_closure_iff_nhds]
    intro U hU
    obtain ⟨y, ⟨hyU, hyf⟩, _⟩ := accPt_iff_nhds.mp hx U hU
    exact ⟨y, hyU, hyf⟩
  rw [← image_univ, (hcl univ).closure_eq, image_univ] at hxcl
  obtain ⟨n, rfl⟩ := hxcl
  have hne : f n ∉ f '' ({n}ᶜ : Set ℕ) := by
    rintro ⟨m, hm, hmn⟩; exact hm (hf_inj hmn)
  have hopen : IsOpen ((f '' ({n}ᶜ : Set ℕ))ᶜ) := (hcl _).isOpen_compl
  obtain ⟨y, ⟨hy1, hy2⟩, hyne⟩ := accPt_iff_nhds.mp hx _ (hopen.mem_nhds hne)
  obtain ⟨m, rfl⟩ := hy2
  exact hy1 ⟨m, fun h ↦ hyne (congrArg f h), rfl⟩

/-- `HewittCondensedLongPlank.Space` does not satisfy the countable chain condition. -/
theorem hewittCondensedLongPlank_not_ccc :
    ¬∀ S : Set (Set HewittCondensedLongPlank.Space),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro hccc
  let B₀ : Set Plank := {p | p.val.1 ≠ OnePoint.infty ∧ (p.val.2 : ℝ) < 1 / 2}
  have hB₀o : IsOpen B₀ :=
    (isOpen_ne.preimage (continuous_fst.comp continuous_subtypeVal)).inter
      (isOpen_lt (continuous_subtypeVal.comp (continuous_snd.comp continuous_subtypeVal))
        continuous_const)
  have hB₀_slot : ∀ m : ℤ, ∀ p ∈ B₀, gluing.slot m p = m := by
    intro m p hp
    unfold DoubleJones.Data.slot
    have hH : p ∉ gluing.H := by
      intro h; change p.val.2 = 1 at h
      have h2 := hp.2; rw [h] at h2; norm_num at h2
    have hK : p ∉ gluing.K := hp.1
    simp only [hH, ↓reduceIte, hK]
  let S₀ : ℝ → ℝ → Set ConnectedLongPlankCorkscrew.Space := fun r i ↦
    if i = r then {t | match t with
      | .neg => False | .pos => False | .point m y => m = 0 ∧ y ∈ B₀} else ∅
  let T : ℝ → Bool → Set ConnectedLongPlankCorkscrew.Space := fun _ b ↦
    match b with
    | false => {t | match t with | .neg => True | .pos => False | .point m _ => m ≤ -2}
    | true => {t | match t with | .neg => False | .pos => True | .point m _ => 2 ≤ m}
  let U : ℝ → Set HewittCondensedLongPlank.Space :=
    fun r ↦ HewittCondensedLongPlank.grow HewittCondensedLongPlank.pairs (S₀ r) T
  have hS₀_open : ∀ r i, IsOpen (S₀ r i) := by
    intro r i; dsimp only [S₀]; split_ifs
    · apply isOpen_coinduced.mpr
      rw [DoubleJones.Raw.isOpen_iff]
      refine ⟨fun m ↦ ?_, fun h ↦ h.elim, fun h ↦ h.elim⟩
      by_cases hm : m = 0
      · subst hm
        have heq : DoubleJones.Raw.layer 0 ⁻¹' (gluing.quotient ⁻¹'
            {t : ConnectedLongPlankCorkscrew.Space | match t with
              | .neg => False | .pos => False | .point m y => m = 0 ∧ y ∈ B₀}) = B₀ := by
          ext y
          simp only [Set.mem_preimage, Set.mem_ofPred_eq, DoubleJones.Data.quotient]
          exact ⟨fun ⟨_, hy⟩ ↦ hy, fun hy ↦ ⟨hB₀_slot 0 y hy, hy⟩⟩
        rw [heq]; exact hB₀o
      · have heq : DoubleJones.Raw.layer m ⁻¹' (gluing.quotient ⁻¹'
            {t : ConnectedLongPlankCorkscrew.Space | match t with
              | .neg => False | .pos => False | .point m y => m = 0 ∧ y ∈ B₀}) = ∅ := by
          ext y
          simp only [Set.mem_preimage, Set.mem_ofPred_eq, mem_empty_iff_false, iff_false,
            DoubleJones.Data.quotient]
          rintro ⟨hslot, hy⟩
          rw [hB₀_slot m y hy] at hslot; exact hm hslot
        rw [heq]; exact isOpen_empty
    · exact isOpen_empty
  have hT_open : ∀ i b, IsOpen (T i b) := fun _ b ↦ by
    cases b
    · exact isOpen_negTail_doubleJones gluing
    · exact isOpen_posTail_doubleJones gluing
  have hS₀_notip : ∀ r i c, HewittCondensedLongPlank.tip c ∉ S₀ r i := by
    intro r i c; dsimp only [S₀, HewittCondensedLongPlank.tip]
    split_ifs <;> cases c <;> simp
  have hT_tip : ∀ i b c, HewittCondensedLongPlank.tip c ∈ T i b ↔ c = b := by
    intro i b c; cases b <;> cases c <;> simp [T, HewittCondensedLongPlank.tip]
  have hU_open : ∀ r, IsOpen (U r) := fun r ↦
    HewittCondensedLongPlank.isOpen_grow (hS₀_notip r) hT_tip (hS₀_open r) hT_open
  have hU_mem : ∀ r : ℝ,
      (⟨⟨r, 0, finitePoint (⊥, 0)⟩⟩ : HewittCondensedLongPlank.Space) ∈ U r := fun r ↦ by
    apply HewittCondensedLongPlank.Reached.seed
    simp only [S₀, ↓reduceIte, HewittCondensedLongPlank.ordinary, Set.mem_ofPred_eq, true_and, B₀,
      finitePoint]
    exact ⟨OnePoint.coe_ne_infty _, by norm_num⟩
  have hU_disj : ∀ r s : ℝ, r ≠ s → Disjoint (U r) (U s) := by
    intro r s hrs
    rw [Set.disjoint_left]
    intro x hxr hxs
    have hsub : U r ⊆ (U s)ᶜ := by
      apply HewittCondensedLongPlank.grow_subset
      · intro z hz hzs
        change HewittCondensedLongPlank.ordinary z.toPoint ∈
          HewittCondensedLongPlank.copy HewittCondensedLongPlank.pairs
            z.toPoint.index ⁻¹' U s at hzs
        rw [HewittCondensedLongPlank.preimage_grow (hS₀_notip s) hT_tip] at hzs
        dsimp only [S₀] at hz
        split_ifs at hz with hi
        · rcases hzs with hs1 | hs2
          · dsimp only [S₀] at hs1
            split_ifs at hs1 with hi2
            · exact hrs (hi.symm.trans hi2)
            · exact hs1
          · obtain ⟨c, -, htc⟩ := mem_iUnion₂.mp hs2
            cases c <;> (simp only [T, HewittCondensedLongPlank.ordinary,
              Set.mem_ofPred_eq] at htc hz; omega)
        · exact hz
      · intro z b hnot hz hzs
        change HewittCondensedLongPlank.ordinary z.toPoint ∈
          HewittCondensedLongPlank.copy HewittCondensedLongPlank.pairs
            z.toPoint.index ⁻¹' U s at hzs
        rw [HewittCondensedLongPlank.preimage_grow (hS₀_notip s) hT_tip] at hzs
        rcases hzs with hs1 | hs2
        · dsimp only [S₀] at hs1
          split_ifs at hs1
          · cases b <;> (simp only [T, HewittCondensedLongPlank.ordinary,
              Set.mem_ofPred_eq] at hz hs1; omega)
          · exact hs1
        · obtain ⟨c, hc, htc⟩ := mem_iUnion₂.mp hs2
          cases b <;> cases c
          · exact hnot hc
          · simp only [T, HewittCondensedLongPlank.ordinary,
              Set.mem_ofPred_eq] at hz htc; omega
          · simp only [T, HewittCondensedLongPlank.ordinary,
              Set.mem_ofPred_eq] at hz htc; omega
          · exact hnot hc
    exact hsub hxr hxs
  have hU_inj : Function.Injective U := fun r s h ↦ by
    by_contra hrs
    exact Set.disjoint_left.mp (hU_disj r s hrs) (hU_mem r) (h ▸ hU_mem r)
  have hc : (range U).Countable := hccc (range U)
    (by rintro _ ⟨r, rfl⟩; exact ⟨hU_open r, _, hU_mem r⟩)
    (by rintro _ ⟨r, rfl⟩ _ ⟨s, rfl⟩ hne; exact hU_disj r s fun h ↦ hne (congrArg U h))
  exact not_countable (α := ℝ) (countable_univ_iff.mp
    (countable_of_injective_of_countable_image hU_inj.injOn (by simpa only [image_univ] using hc)))

/-- `HewittCondensedLongPlank.Space` has no countable dispersion set. -/
theorem hewittCondensedLongPlank_not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet HewittCondensedLongPlank.Space := by
  rintro ⟨S, hSc, htd⟩
  have hex : ∃ r : ℝ, ∀ y : Plank,
      HewittCondensedLongPlank.copy HewittCondensedLongPlank.pairs r (gluing.chart 0 y) ∉ S := by
    by_contra hall; push Not at hall
    have hsub : (univ : Set ℝ) ⊆ (fun x : HewittCondensedLongPlank.Space ↦
        x.toPoint.index) '' S := by
      intro r _
      obtain ⟨y, hy⟩ := hall r
      exact ⟨_, hy, rfl⟩
    exact not_countable (α := ℝ) (countable_univ_iff.mp ((hSc.image _).mono hsub))
  obtain ⟨r, hr⟩ := hex
  have hchart := HewittCondensedLongPlank.closedEmbedding_chart
    (attach := HewittCondensedLongPlank.pairs) r 0
  have hss := htd (range (HewittCondensedLongPlank.copy HewittCondensedLongPlank.pairs r ∘
      gluing.chart 0))
    (by rintro _ ⟨y, rfl⟩; exact hr y)
    (by
      rw [← image_univ]
      have : PreconnectedSpace Plank := inferInstance
      exact isPreconnected_univ.image _ hchart.continuous.continuousOn)
  have heq := hss ⟨finitePoint (⊥, 0), rfl⟩ ⟨finitePoint (⊥, 1), rfl⟩
  have h01 := congrArg (fun p : Plank ↦ (p.val.2 : ℝ)) (hchart.injective heq)
  norm_num [finitePoint] at h01

/-- `HewittCondensedLongPlank.Space` is meagre (not of second category). -/
theorem hewittCondensedLongPlank_not_secondCategory :
    ¬¬IsMeagre (univ : Set HewittCondensedLongPlank.Space) := by
  intro hnot
  apply hnot
  rw [isMeagre_iff_countable_union_isNowhereDense]
  refine ⟨range (fun n : ℤ ↦ range (HewittCondensedLongPlank.bandMap
      HewittCondensedLongPlank.pairs n)), ?_, countable_range _, ?_⟩
  · rintro _ ⟨n, rfl⟩
    rw [IsNowhereDense,
      (HewittCondensedLongPlank.closedEmbedding_bandMap n).isClosed_range.closure_eq]
    apply eq_empty_iff_forall_notMem.mpr
    intro z hz
    let j : ℝ := HewittCondensedLongPlank.pairs.symm (z.toPoint, z.toPoint)
    have hjpos : HewittCondensedLongPlank.copy HewittCondensedLongPlank.pairs j .pos = z :=
      HewittCondensedLongPlank.Condensed.ext
        (by simp only [HewittCondensedLongPlank.copy, Equiv.apply_symm_apply, j])
    have hopen : IsOpen (gluing.quotient ⁻¹'
        (HewittCondensedLongPlank.copy HewittCondensedLongPlank.pairs j ⁻¹'
          interior (range (HewittCondensedLongPlank.bandMap
            HewittCondensedLongPlank.pairs n)))) :=
      isOpen_coinduced.mp
        (isOpen_interior.preimage (HewittCondensedLongPlank.continuous_copy j))
    have hpos : DoubleJones.Raw.pos ∈ gluing.quotient ⁻¹'
        (HewittCondensedLongPlank.copy HewittCondensedLongPlank.pairs j ⁻¹'
          interior (range (HewittCondensedLongPlank.bandMap
            HewittCondensedLongPlank.pairs n))) := by
      change HewittCondensedLongPlank.copy HewittCondensedLongPlank.pairs j .pos ∈
        interior (range (HewittCondensedLongPlank.bandMap
          HewittCondensedLongPlank.pairs n))
      exact hjpos.symm ▸ hz
    obtain ⟨N, hN⟩ := (DoubleJones.Raw.isOpen_iff.mp hopen).2.2 hpos
    let y₀ : Plank := finitePoint (⊥, 0)
    let m : ℤ := max N (max n (-n) + 3)
    have hmem : HewittCondensedLongPlank.copy HewittCondensedLongPlank.pairs j
        (gluing.quotient (.layer m y₀)) ∈
        range (HewittCondensedLongPlank.bandMap HewittCondensedLongPlank.pairs n) :=
      interior_subset (hN m (le_max_left _ _) y₀)
    obtain ⟨⟨i', y'⟩, hy'⟩ := hmem
    have hslot_m : gluing.slot m y₀ = m := by
      unfold DoubleJones.Data.slot
      have hH : y₀ ∉ gluing.H := by
        intro h; have := congrArg Subtype.val h; norm_num [y₀, finitePoint] at this
      have hK : y₀ ∉ gluing.K := OnePoint.coe_ne_infty _
      simp only [hH, ↓reduceIte, hK]
    have hlev : gluing.slot n y' = m := by
      have := congrArg (fun x : HewittCondensedLongPlank.Space ↦ x.toPoint.level) hy'
      simpa [HewittCondensedLongPlank.bandMap, HewittCondensedLongPlank.copy,
        DoubleJones.Data.chart, DoubleJones.Data.quotient, hslot_m] using this
    have hslot_le : gluing.slot n y' ≤ max n (-n) + 1 := by
      unfold DoubleJones.Data.slot; split_ifs <;> omega
    omega
  · intro x _
    have hx := HewittCondensedLongPlank.iUnion_band
      (attach := HewittCondensedLongPlank.pairs) ▸ mem_univ x
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    exact mem_sUnion.mpr ⟨_, ⟨n, rfl⟩, hn⟩

end HewittCondensedLongPlank

/-! ### 12. `HewittTPDRudinBernstein.Space` -/

section HewittTPDRudinBernstein

open BernsteinTPDCorkscrew (Level gluing)

private theorem hewittTPD_closedEmbedding_chart (B : Type) [TopologicalSpace B]
    (i : B ⊕ ℝ) (n : ℤ) :
    IsClosedEmbedding (HewittTPDCondensation.copy (HewittTPDCondensation.pairs B) i ∘
      gluing.chart n) := by
  have hband := HewittTPDCondensation.closedEmbedding_bandMap
    (attach := HewittTPDCondensation.pairs B) n
  have hsig : IsClosedEmbedding (fun y : Level ↦ (⟨i, y⟩ : Σ _ : B ⊕ ℝ, Level)) :=
    IsClosedEmbedding.of_continuous_injective_isClosedMap
      (continuous_sigmaMk (σ := fun _ : B ⊕ ℝ ↦ Level) (i := i))
      (fun _ _ h ↦ by simpa only [Sigma.mk.injEq, heq_eq_eq, true_and] using h) (fun s hs ↦ by
        rw [isClosed_sigma_iff]
        intro j
        by_cases hj : j = i
        · subst hj
          have heq : (Sigma.mk (β := fun _ : B ⊕ ℝ ↦ Level) j) ⁻¹'
              ((fun y : Level ↦ (⟨j, y⟩ : Σ _ : B ⊕ ℝ, Level)) '' s) = s := by
            ext y; simp only [mem_preimage, mem_image, Sigma.mk.injEq, heq_eq_eq, true_and,
                exists_eq_right]
          rwa [heq]
        · have heq : (Sigma.mk (β := fun _ : B ⊕ ℝ ↦ Level) j) ⁻¹'
              ((fun y : Level ↦ (⟨i, y⟩ : Σ _ : B ⊕ ℝ, Level)) '' s) = ∅ := by
            ext y; simp only [mem_preimage, mem_image, Sigma.mk.injEq, Ne.symm hj, heq_eq_eq,
                false_and, and_false, exists_const, mem_empty_iff_false]
          rw [heq]; exact isClosed_empty)
  exact hband.comp hsig

/-- `HewittTPDRudinBernstein.Space` has cardinality at least `𝔠`. -/
theorem hewittTPDRudinBernstein_not_card_lt_continuum :
    ¬(#HewittTPDRudinBernstein.Space < 𝔠) := by
  rw [not_lt, ← Cardinal.mk_real]
  exact Cardinal.mk_le_of_injective
    (f := fun r : ℝ ↦ (⟨.cork (.inr r) 0 (BernsteinTPDCorkscrew.axis 0)⟩ :
      HewittTPDRudinBernstein.Space))
    fun a b h ↦ by
      have := congrArg (fun x : HewittTPDRudinBernstein.Space ↦ x.toRaw) h
      simpa only [HewittTPDCondensation.RawPoint.cork.injEq, Sum.inr.injEq, and_self,
          and_true] using this

/-- `RudinDowker.Space` is not countably tight (non-discrete T₁ P-space). -/
private theorem rudinDowker_not_countablyTightSpace :
    ¬CountablyTightSpace RudinDowker.Space := by
  intro hct
  have hnot_disc : ∃ x : RudinDowker.Space, ¬IsOpen ({x} : Set RudinDowker.Space) := by
    by_contra hall; push Not at hall
    have : DiscreteTopology RudinDowker.Space := discreteTopology_iff_isOpen_singleton.mpr hall
    exact RudinDowker.not_countablyParacompactSpace
      ⟨fun U _ _ hU ↦ ⟨range (fun x : RudinDowker.Space ↦ ({x} : Set RudinDowker.Space)),
        by rintro _ ⟨x, rfl⟩; exact isOpen_discrete _,
        eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨{x}, ⟨x, rfl⟩, rfl⟩,
        fun x ↦ ⟨{x}, (isOpen_discrete _).mem_nhds rfl,
          ((finite_singleton (⟨{x}, ⟨x, rfl⟩⟩ :
            ↥(range (fun y : RudinDowker.Space ↦ ({y} : Set RudinDowker.Space))))).subset
            fun V hV ↦ by
              rcases V with ⟨S, y, rfl⟩
              obtain ⟨z, hz1, hz2⟩ := hV
              have h1 : z = x := hz2
              have h2 : z = y := hz1
              exact Subtype.ext (by rw [h2.symm.trans h1]))⟩,
        by
          rintro _ ⟨x, rfl⟩
          obtain ⟨W, hWU, hxW⟩ := mem_sUnion.mp (hU ▸ mem_univ x)
          exact ⟨W, hWU, singleton_subset_iff.mpr hxW⟩⟩⟩
  obtain ⟨x, hx⟩ := hnot_disc
  have hxcl : x ∈ closure ({x}ᶜ : Set RudinDowker.Space) := by
    rw [closure_compl, mem_compl_iff]
    intro hint
    exact hx (isOpen_iff_mem_nhds.mpr fun y hy ↦ by
      obtain rfl := mem_singleton_iff.mp hy
      exact mem_interior_iff_mem_nhds.mp hint)
  obtain ⟨C, hCsub, hCc, hxC⟩ := hct.out ({x}ᶜ) x hxcl
  have hCcl : IsClosed C := PSpace.isClosed_of_countable hCc
  exact hCsub (hCcl.closure_eq ▸ hxC) rfl

/-- `HewittTPDRudinBernstein.Space` is not countably tight. -/
theorem hewittTPDRudinBernstein_not_countablyTightSpace :
    ¬CountablyTightSpace HewittTPDRudinBernstein.Space :=
  not_countablyTightSpace_of_isInducing
    ((HewittTPDCondensation.isClosedEmbedding_base
      (attach := HewittTPDCondensation.pairs RudinBernsteinSpace)).comp
      CompleteBernsteinSpace.isClosedEmbedding_vertex).isEmbedding.isInducing
    rudinDowker_not_countablyTightSpace

/-- `HewittTPDRudinBernstein.Space` is not sequentially discrete. -/
theorem hewittTPDRudinBernstein_not_sequentiallyDiscreteSpace :
    ¬SequentiallyDiscreteSpace HewittTPDRudinBernstein.Space := by
  intro hsd
  obtain ⟨q, hq2, hqB⟩ := BernsteinPlane.dense_carrier.inter_open_nonempty
    {q : ℝ × ℝ | 0 < q.2} (isOpen_lt continuous_const continuous_snd) ⟨(0, 1), by norm_num⟩
  let y₀ : Level := BernsteinTPDCorkscrew.ofCarrier hq2.le hqB
  have hy₀ : 0 < (BernsteinTPDCorkscrew.toPlane y₀).2 := by
    simpa [y₀, BernsteinTPDCorkscrew.toPlane_ofCarrier] using hq2
  have h1 : Tendsto (fun n : ℕ ↦ (DoubleJones.Space.point ((n : ℤ) + 2) y₀ :
      BernsteinTPDCorkscrew.Space)) atTop (𝓝 .pos) := by
    rw [tendsto_nhds]
    intro W hWo hposW
    have hraw : IsOpen (gluing.quotient ⁻¹' W) := isOpen_coinduced.mp hWo
    obtain ⟨N, hN⟩ := (DoubleJones.Raw.isOpen_iff.mp hraw).2.2 hposW
    refine eventually_atTop.mpr ⟨(max N 0).toNat, fun n hn ↦ ?_⟩
    have hmem := hN ((n : ℤ) + 2) (by omega) y₀
    change DoubleJones.Space.point (gluing.slot ((n : ℤ) + 2) y₀) y₀ ∈ W at hmem
    rwa [BernsteinTPDCorkscrew.slot_of_pos_snd _ hy₀] at hmem
  let j : RudinBernsteinSpace ⊕ ℝ := .inr 0
  have ht : Tendsto (fun n : ℕ ↦ HewittTPDCondensation.copy
      (HewittTPDCondensation.pairs RudinBernsteinSpace) j (.point ((n : ℤ) + 2) y₀))
      atTop (𝓝 (HewittTPDCondensation.copy
        (HewittTPDCondensation.pairs RudinBernsteinSpace) j .pos)) :=
    ((HewittTPDCondensation.continuous_copy j).tendsto .pos).comp h1
  have hev := hsd.eventually_eq_of_tendsto _ _ ht
  obtain ⟨N, hN⟩ := eventually_atTop.mp hev
  have h0 := hN N le_rfl
  have h1' := hN (N + 1) (by omega)
  have heq := congrArg (fun x : HewittTPDRudinBernstein.Space ↦ x.toRaw) (h0.trans h1'.symm)
  simp only [HewittTPDCondensation.copy, HewittTPDCondensation.RawPoint.cork.injEq] at heq
  omega

/-- `HewittTPDRudinBernstein.Space` does not satisfy the countable chain condition. -/
theorem hewittTPDRudinBernstein_not_ccc :
    ¬∀ S : Set (Set HewittTPDRudinBernstein.Space),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  classical
  intro hccc
  let B₀ : Set Level := {p : Level | 0 < (BernsteinTPDCorkscrew.toPlane p).2}
  have hB₀o : IsOpen B₀ :=
    isOpen_lt continuous_const (continuous_snd.comp BernsteinTPDCorkscrew.continuous_toPlane)
  have hB₀_ne : B₀.Nonempty := by
    obtain ⟨q, hq2, hqB⟩ := BernsteinPlane.dense_carrier.inter_open_nonempty
      {q : ℝ × ℝ | 0 < q.2} (isOpen_lt continuous_const continuous_snd) ⟨(0, 1), by norm_num⟩
    exact ⟨BernsteinTPDCorkscrew.ofCarrier hq2.le hqB, by
      simpa only [mem_ofPred_eq, BernsteinTPDCorkscrew.toPlane_ofCarrier, B₀] using hq2⟩
  obtain ⟨y₀, hy₀⟩ := hB₀_ne
  let S₀ : ℝ → (RudinBernsteinSpace ⊕ ℝ) → Set BernsteinTPDCorkscrew.Space := fun r i ↦
    if i = .inr r then {t | match t with
      | .neg => False | .pos => False | .point m y => m = 0 ∧ y ∈ B₀} else ∅
  let T : (RudinBernsteinSpace ⊕ ℝ) → Bool → Set BernsteinTPDCorkscrew.Space := fun _ b ↦
    match b with
    | false => {t | match t with | .neg => True | .pos => False | .point m _ => m ≤ -2}
    | true => {t | match t with | .neg => False | .pos => True | .point m _ => 2 ≤ m}
  let U : ℝ → Set HewittTPDRudinBernstein.Space := fun r ↦
    HewittTPDCondensation.grow (HewittTPDCondensation.pairs RudinBernsteinSpace) ∅ (S₀ r) T
  have hS₀_open : ∀ r i, IsOpen (S₀ r i) := by
    intro r i; dsimp only [S₀]; split_ifs
    · apply isOpen_coinduced.mpr
      rw [DoubleJones.Raw.isOpen_iff]
      refine ⟨fun m ↦ ?_, fun h ↦ h.elim, fun h ↦ h.elim⟩
      by_cases hm : m = 0
      · subst hm
        have heq : DoubleJones.Raw.layer 0 ⁻¹' (gluing.quotient ⁻¹'
            {t : BernsteinTPDCorkscrew.Space | match t with
              | .neg => False | .pos => False | .point m y => m = 0 ∧ y ∈ B₀}) = B₀ := by
          ext y
          simp only [Set.mem_preimage, Set.mem_ofPred_eq, DoubleJones.Data.quotient]
          exact ⟨fun ⟨_, hy⟩ ↦ hy, fun hy ↦
            ⟨BernsteinTPDCorkscrew.slot_of_pos_snd 0 hy, hy⟩⟩
        rw [heq]; exact hB₀o
      · have heq : DoubleJones.Raw.layer m ⁻¹' (gluing.quotient ⁻¹'
            {t : BernsteinTPDCorkscrew.Space | match t with
              | .neg => False | .pos => False | .point m y => m = 0 ∧ y ∈ B₀}) = ∅ := by
          ext y
          simp only [Set.mem_preimage, Set.mem_ofPred_eq, mem_empty_iff_false, iff_false,
            DoubleJones.Data.quotient]
          rintro ⟨hslot, hy⟩
          rw [BernsteinTPDCorkscrew.slot_of_pos_snd m hy] at hslot; exact hm hslot
        rw [heq]; exact isOpen_empty
    · exact isOpen_empty
  have hT_open : ∀ i b, IsOpen (T i b) := fun _ b ↦ by
    cases b
    · exact isOpen_negTail_doubleJones gluing
    · exact isOpen_posTail_doubleJones gluing
  have hS₀_notip : ∀ r i c, HewittTPDCondensation.tip c ∉ S₀ r i := by
    intro r i c; dsimp only [S₀, HewittTPDCondensation.tip]
    split_ifs <;> cases c <;> simp
  have hT_tip : ∀ i b c, HewittTPDCondensation.tip c ∈ T i b ↔ c = b := by
    intro i b c; cases b <;> cases c <;> simp [T, HewittTPDCondensation.tip]
  have hU_open : ∀ r, IsOpen (U r) := fun r ↦
    HewittTPDCondensation.isOpen_grow (hS₀_notip r) hT_tip isOpen_empty (hS₀_open r) hT_open
  have hU_mem : ∀ r : ℝ,
      (⟨.cork (.inr r) 0 y₀⟩ : HewittTPDRudinBernstein.Space) ∈ U r := fun r ↦
    HewittTPDCondensation.Reached.corkSeed (.inr r) 0 y₀ (by simp [S₀, hy₀])
  have hU_disj : ∀ r s : ℝ, r ≠ s → Disjoint (U r) (U s) := by
    intro r s hrs
    rw [Set.disjoint_left]
    intro x hxr hxs
    have hsub : U r ⊆ (U s)ᶜ := by
      apply HewittTPDCondensation.grow_subset
      · intro _ hb; exact hb.elim
      · intro i k y ht hts
        change DoubleJones.Space.point k y ∈
          HewittTPDCondensation.copy (HewittTPDCondensation.pairs RudinBernsteinSpace) i ⁻¹'
            U s at hts
        rw [HewittTPDCondensation.preimage_copy_grow (S₀ := ∅) (hS₀_notip s) hT_tip] at hts
        dsimp only [S₀] at ht
        split_ifs at ht with hi
        · rcases hts with hs1 | hs2
          · dsimp only [S₀] at hs1
            split_ifs at hs1 with hi2
            · exact hrs (Sum.inr.inj (hi.symm.trans hi2))
            · exact hs1
          · obtain ⟨c, -, htc⟩ := mem_iUnion₂.mp hs2
            cases c <;> (simp only [T, Set.mem_ofPred_eq] at htc ht; omega)
        · exact ht
      · intro i k y b hnot ht hts
        change DoubleJones.Space.point k y ∈
          HewittTPDCondensation.copy (HewittTPDCondensation.pairs RudinBernsteinSpace) i ⁻¹'
            U s at hts
        rw [HewittTPDCondensation.preimage_copy_grow (S₀ := ∅) (hS₀_notip s) hT_tip] at hts
        rcases hts with hs1 | hs2
        · dsimp only [S₀] at hs1
          split_ifs at hs1
          · cases b <;> (simp only [T, Set.mem_ofPred_eq] at ht hs1; omega)
          · exact hs1
        · obtain ⟨c, hc, htc⟩ := mem_iUnion₂.mp hs2
          cases b <;> cases c
          · exact hnot hc
          · simp only [T, Set.mem_ofPred_eq] at ht htc; omega
          · simp only [T, Set.mem_ofPred_eq] at ht htc; omega
          · exact hnot hc
    exact hsub hxr hxs
  have hU_inj : Function.Injective U := fun r s h ↦ by
    by_contra hrs
    exact Set.disjoint_left.mp (hU_disj r s hrs) (hU_mem r) (h ▸ hU_mem r)
  have hc : (range U).Countable := hccc (range U)
    (by rintro _ ⟨r, rfl⟩; exact ⟨hU_open r, _, hU_mem r⟩)
    (by rintro _ ⟨r, rfl⟩ _ ⟨s, rfl⟩ hne; exact hU_disj r s fun h ↦ hne (congrArg U h))
  exact not_countable (α := ℝ) (countable_univ_iff.mp
    (countable_of_injective_of_countable_image hU_inj.injOn (by simpa only [image_univ] using hc)))

/-- `HewittTPDRudinBernstein.Space` has no countable dispersion set. -/
theorem hewittTPDRudinBernstein_not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet HewittTPDRudinBernstein.Space := by
  rintro ⟨S, hSc, htd⟩
  let idx : HewittTPDRudinBernstein.Space → Option ℝ := fun x ↦
    match x.toRaw with
    | .base _ => none
    | .cork (.inl _) _ _ => none
    | .cork (.inr r) _ _ => some r
  have hex : ∃ r : ℝ, ∀ y : Level,
      HewittTPDCondensation.copy (HewittTPDCondensation.pairs RudinBernsteinSpace) (.inr r)
        (gluing.chart 0 y) ∉ S := by
    by_contra hall; push Not at hall
    have hsub : range (some : ℝ → Option ℝ) ⊆ idx '' S := by
      rintro _ ⟨r, rfl⟩
      obtain ⟨y, hy⟩ := hall r
      exact ⟨_, hy, rfl⟩
    have hc : (range (some : ℝ → Option ℝ)).Countable := (hSc.image idx).mono hsub
    exact not_countable (α := ℝ) (countable_univ_iff.mp
      (countable_of_injective_of_countable_image (Option.some_injective ℝ).injOn
        (by simpa only [image_univ] using hc)))
  obtain ⟨r, hr⟩ := hex
  have hchart := hewittTPD_closedEmbedding_chart RudinBernsteinSpace (.inr r) 0
  have hss := htd (range (HewittTPDCondensation.copy
      (HewittTPDCondensation.pairs RudinBernsteinSpace) (.inr r) ∘ gluing.chart 0))
    (by rintro _ ⟨y, rfl⟩; exact hr y)
    (by
      rw [← image_univ]
      have : PreconnectedSpace Level := inferInstance
      exact isPreconnected_univ.image _ hchart.continuous.continuousOn)
  have heq := hss ⟨BernsteinTPDCorkscrew.axis 0, rfl⟩ ⟨BernsteinTPDCorkscrew.axis 1, rfl⟩
  have h01 := BernsteinTPDCorkscrew.axis_injective (hchart.injective heq)
  norm_num at h01

/-- `HewittTPDRudinBernstein.Space` is meagre (not of second category). -/
theorem hewittTPDRudinBernstein_not_secondCategory :
    ¬¬IsMeagre (univ : Set HewittTPDRudinBernstein.Space) := by
  intro hnot
  apply hnot
  rw [isMeagre_iff_countable_union_isNowhereDense]
  obtain ⟨q, hq2, hqB⟩ := BernsteinPlane.dense_carrier.inter_open_nonempty
    {q : ℝ × ℝ | 0 < q.2} (isOpen_lt continuous_const continuous_snd) ⟨(0, 1), by norm_num⟩
  let y₀ : Level := BernsteinTPDCorkscrew.ofCarrier hq2.le hqB
  have hy₀ : 0 < (BernsteinTPDCorkscrew.toPlane y₀).2 := by
    simpa [y₀, BernsteinTPDCorkscrew.toPlane_ofCarrier] using hq2
  refine ⟨insert (range (HewittTPDCondensation.base
      (HewittTPDCondensation.pairs RudinBernsteinSpace)))
      (range (fun n : ℤ ↦ range (HewittTPDCondensation.bandMap
        (HewittTPDCondensation.pairs RudinBernsteinSpace) n))), ?_,
      (countable_range _).insert _, ?_⟩
  · rintro A (rfl | ⟨n, rfl⟩)
    · rw [IsNowhereDense, (HewittTPDCondensation.isClosedEmbedding_base
        (attach := HewittTPDCondensation.pairs RudinBernsteinSpace)).isClosed_range.closure_eq]
      apply eq_empty_iff_forall_notMem.mpr
      intro z hz
      let j : RudinBernsteinSpace ⊕ ℝ :=
        (HewittTPDCondensation.pairs RudinBernsteinSpace).symm (z.toRaw, z.toRaw)
      have hjpos : HewittTPDCondensation.copy
          (HewittTPDCondensation.pairs RudinBernsteinSpace) j .pos = z :=
        HewittTPDCondensation.Condensed.ext (by simp [j, HewittTPDCondensation.copy])
      have hopen : IsOpen (gluing.quotient ⁻¹'
          (HewittTPDCondensation.copy (HewittTPDCondensation.pairs RudinBernsteinSpace) j ⁻¹'
            interior (range (HewittTPDCondensation.base
              (HewittTPDCondensation.pairs RudinBernsteinSpace))))) :=
        isOpen_coinduced.mp
          (isOpen_interior.preimage (HewittTPDCondensation.continuous_copy j))
      have hpos : DoubleJones.Raw.pos ∈ gluing.quotient ⁻¹'
          (HewittTPDCondensation.copy (HewittTPDCondensation.pairs RudinBernsteinSpace) j ⁻¹'
            interior (range (HewittTPDCondensation.base
              (HewittTPDCondensation.pairs RudinBernsteinSpace)))) := by
        change HewittTPDCondensation.copy
            (HewittTPDCondensation.pairs RudinBernsteinSpace) j .pos ∈
          interior (range (HewittTPDCondensation.base
            (HewittTPDCondensation.pairs RudinBernsteinSpace)))
        exact hjpos.symm ▸ hz
      obtain ⟨N, hN⟩ := (DoubleJones.Raw.isOpen_iff.mp hopen).2.2 hpos
      have hmem : HewittTPDCondensation.copy (HewittTPDCondensation.pairs RudinBernsteinSpace) j
          (gluing.quotient (.layer N y₀)) ∈
          range (HewittTPDCondensation.base (HewittTPDCondensation.pairs RudinBernsteinSpace)) :=
        interior_subset (hN N le_rfl y₀)
      obtain ⟨b, hb⟩ := hmem
      have hraw := congrArg (fun x : HewittTPDRudinBernstein.Space ↦ x.toRaw) hb
      cases hraw
    · rw [IsNowhereDense, (HewittTPDCondensation.closedEmbedding_bandMap
        (attach := HewittTPDCondensation.pairs RudinBernsteinSpace) n).isClosed_range.closure_eq]
      apply eq_empty_iff_forall_notMem.mpr
      intro z hz
      let j : RudinBernsteinSpace ⊕ ℝ :=
        (HewittTPDCondensation.pairs RudinBernsteinSpace).symm (z.toRaw, z.toRaw)
      have hjpos : HewittTPDCondensation.copy
          (HewittTPDCondensation.pairs RudinBernsteinSpace) j .pos = z :=
        HewittTPDCondensation.Condensed.ext (by simp [j, HewittTPDCondensation.copy])
      have hopen : IsOpen (gluing.quotient ⁻¹'
          (HewittTPDCondensation.copy (HewittTPDCondensation.pairs RudinBernsteinSpace) j ⁻¹'
            interior (range (HewittTPDCondensation.bandMap
              (HewittTPDCondensation.pairs RudinBernsteinSpace) n)))) :=
        isOpen_coinduced.mp
          (isOpen_interior.preimage (HewittTPDCondensation.continuous_copy j))
      have hpos : DoubleJones.Raw.pos ∈ gluing.quotient ⁻¹'
          (HewittTPDCondensation.copy (HewittTPDCondensation.pairs RudinBernsteinSpace) j ⁻¹'
            interior (range (HewittTPDCondensation.bandMap
              (HewittTPDCondensation.pairs RudinBernsteinSpace) n))) := by
        change HewittTPDCondensation.copy
            (HewittTPDCondensation.pairs RudinBernsteinSpace) j .pos ∈
          interior (range (HewittTPDCondensation.bandMap
            (HewittTPDCondensation.pairs RudinBernsteinSpace) n))
        exact hjpos.symm ▸ hz
      obtain ⟨N, hN⟩ := (DoubleJones.Raw.isOpen_iff.mp hopen).2.2 hpos
      let m : ℤ := max N (max n (-n) + 3)
      have hmem : HewittTPDCondensation.copy (HewittTPDCondensation.pairs RudinBernsteinSpace) j
          (gluing.quotient (.layer m y₀)) ∈
          range (HewittTPDCondensation.bandMap
            (HewittTPDCondensation.pairs RudinBernsteinSpace) n) :=
        interior_subset (hN m (le_max_left _ _) y₀)
      obtain ⟨⟨i', y'⟩, hy'⟩ := hmem
      have hslot_m : gluing.slot m y₀ = m := BernsteinTPDCorkscrew.slot_of_pos_snd m hy₀
      have hraw := congrArg (fun x : HewittTPDRudinBernstein.Space ↦ x.toRaw) hy'
      simp only [HewittTPDCondensation.bandMap, HewittTPDCondensation.copy,
        DoubleJones.Data.chart, DoubleJones.Data.quotient, hslot_m,
        HewittTPDCondensation.RawPoint.cork.injEq] at hraw
      have hslot_le : gluing.slot n y' ≤ max n (-n) + 1 := by
        unfold DoubleJones.Data.slot; split_ifs <;> omega
      omega
  · intro x _
    have hx := HewittTPDCondensation.range_base_union_iUnion_band
      (attach := HewittTPDCondensation.pairs RudinBernsteinSpace) ▸ mem_univ x
    rcases hx with hb | hband
    · exact mem_sUnion.mpr ⟨_, Or.inl rfl, hb⟩
    · obtain ⟨n, hn⟩ := mem_iUnion.mp hband
      exact mem_sUnion.mpr ⟨_, Or.inr ⟨n, rfl⟩, hn⟩

end HewittTPDRudinBernstein

/-! ### 13. `CorkscrewDispersionTreeRudin` -/

section CorkscrewDispersionTreeRudin

open CorkscrewDispersionTree (Node base copy bandMap nodeHull closedEmbedding_bandMap
  isClosedEmbedding_base isClopen_nodeHull)

private theorem cdtRudin_closedEmbedding_plank (b₀ : RudinDowker.Space) :
    IsClosedEmbedding (fun y : DeletedTychonoffPlank ↦
      bandMap (B := RudinDowker.Space) 0 ⟨Node.base b₀, y⟩) :=
  (closedEmbedding_bandMap (B := RudinDowker.Space) 0).comp
    (IsClosedEmbedding.sigmaMk (σ := fun _ : Node RudinDowker.Space ↦ DeletedTychonoffPlank)
      (i := Node.base b₀))

/-- `CorkscrewDispersionTreeRudin` has cardinality at least `𝔠`. -/
theorem cdtRudin_not_card_lt_continuum :
    ¬(#CorkscrewDispersionTreeRudin < 𝔠) := by
  rw [not_lt]
  exact RudinDowker.continuum_le_cardinal.trans
    (Cardinal.mk_le_of_injective (isClosedEmbedding_base (B := RudinDowker.Space)).injective)

/-- `CorkscrewDispersionTreeRudin` is not countably tight. -/
theorem cdtRudin_not_countablyTightSpace :
    ¬CountablyTightSpace CorkscrewDispersionTreeRudin :=
  not_countablyTightSpace_of_isInducing
    (isClosedEmbedding_base (B := RudinDowker.Space)).isEmbedding.isInducing
    rudinDowker_not_countablyTightSpace

/-- `CorkscrewDispersionTreeRudin` is not sequentially discrete. -/
theorem cdtRudin_not_sequentiallyDiscreteSpace :
    ¬SequentiallyDiscreteSpace CorkscrewDispersionTreeRudin := by
  intro hsd
  let b₀ : RudinDowker.Space := Classical.arbitrary RudinDowker.Space
  let emb := cdtRudin_closedEmbedding_plank b₀
  let u : ℕ → DeletedTychonoffPlank := fun n ↦
    ⟨(((⊥ : OmegaOne) : OnePoint OmegaOne), ((n : ℕ) : OnePoint ℕ)), fun h ↦
      OnePoint.coe_ne_infty (⊥ : OmegaOne) (congrArg Prod.fst h)⟩
  let ulim : DeletedTychonoffPlank :=
    ⟨(((⊥ : OmegaOne) : OnePoint OmegaOne), OnePoint.infty), fun h ↦
      OnePoint.coe_ne_infty (⊥ : OmegaOne) (congrArg Prod.fst h)⟩
  have htend : Tendsto u atTop (𝓝 ulim) := by
    rw [tendsto_subtype_rng, Prod.tendsto_iff]
    refine ⟨tendsto_const_nhds, ?_⟩
    rw [tendsto_nhds]
    intro U hUo hUinf
    have hfin : ((((↑) : ℕ → OnePoint ℕ) ⁻¹' U)ᶜ).Finite :=
      ((OnePoint.isOpen_iff_of_mem hUinf).mp hUo).2.finite_of_discrete
    obtain ⟨N, hN⟩ := hfin.bddAbove
    filter_upwards [eventually_gt_atTop N] with n hn
    by_contra hnot
    exact hn.not_ge (hN hnot)
  have htend' : Tendsto (fun n ↦ bandMap (B := RudinDowker.Space) 0 ⟨Node.base b₀, u n⟩) atTop
      (𝓝 (bandMap (B := RudinDowker.Space) 0 ⟨Node.base b₀, ulim⟩)) :=
    (emb.continuous.tendsto ulim).comp htend
  obtain ⟨n, hn⟩ := (hsd.eventually_eq_of_tendsto _ _ htend').exists
  have h1 := emb.injective hn
  exact OnePoint.coe_ne_infty n (congrArg (fun p : DeletedTychonoffPlank ↦ p.val.2) h1)

/-- `CorkscrewDispersionTreeRudin` does not satisfy the countable chain condition. -/
theorem cdtRudin_not_ccc :
    ¬∀ S : Set (Set CorkscrewDispersionTreeRudin),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro hccc
  let b₀ : RudinDowker.Space := Classical.arbitrary RudinDowker.Space
  let pt (α : OmegaOne) : DeletedTychonoffPlank :=
    ⟨((Order.succ α : OmegaOne), (0 : ℕ)), fun h ↦ OnePoint.coe_ne_infty 0 (congrArg Prod.snd h)⟩
  have hpt_inj : Function.Injective pt := fun a b h ↦
    Order.succ_injective (OnePoint.coe_injective
      (congrArg (fun p : DeletedTychonoffPlank ↦ p.val.1) h))
  have hpt_open (α : OmegaOne) : IsOpen ({pt α} : Set DeletedTychonoffPlank) := by
    have hsing : IsOpen ({Order.succ α} : Set OmegaOne) := by
      have heq : ({Order.succ α} : Set OmegaOne) = Ioo α (Order.succ (Order.succ α)) := by
        ext γ
        simp only [mem_singleton_iff, mem_Ioo]
        exact ⟨by rintro rfl; exact ⟨Order.lt_succ α, Order.lt_succ _⟩,
          fun ⟨h1, h2⟩ ↦ le_antisymm (Order.lt_succ_iff.mp h2) (Order.succ_le_of_lt h1)⟩
      rw [heq]; exact isOpen_Ioo
    have h0 : IsOpen ({((0 : ℕ) : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
      have himg : ((↑) : ℕ → OnePoint ℕ) '' {0} = {((0 : ℕ) : OnePoint ℕ)} := image_singleton
      rw [← himg]
      exact OnePoint.isOpenEmbedding_coe.isOpenMap {0} (isOpen_discrete _)
    have hprod : IsOpen
        (({((Order.succ α : OmegaOne) : OnePoint OmegaOne)} : Set (OnePoint OmegaOne)) ×ˢ
        ({((0 : ℕ) : OnePoint ℕ)} : Set (OnePoint ℕ))) := by
      have himg : ((↑) : OmegaOne → OnePoint OmegaOne) '' {Order.succ α} =
          {((Order.succ α : OmegaOne) : OnePoint OmegaOne)} := image_singleton
      rw [← himg]
      exact (OnePoint.isOpenEmbedding_coe.isOpenMap _ hsing).prod h0
    rw [isOpen_induced_iff]
    refine ⟨_, hprod, ?_⟩
    ext y
    simp only [mem_preimage, mem_prod, mem_singleton_iff, pt]
    exact ⟨fun ⟨h1, h2⟩ ↦ Subtype.ext (Prod.ext h1 h2), fun h ↦ by
      have := congrArg Subtype.val h; exact ⟨congrArg Prod.fst this, congrArg Prod.snd this⟩⟩
  let W (α : OmegaOne) : Set TychonoffCorkscrew.Space :=
    {TychonoffCorkscrew.gluing.chart 0 (pt α)}
  have hW_clopen (α : OmegaOne) : IsClopen (W α) := by
    refine ⟨isClosed_singleton, ?_⟩
    have hnotH : pt α ∉ TychonoffCorkscrew.gluing.H := fun hH ↦ OnePoint.coe_ne_infty (0 : ℕ) hH
    have hnotK : pt α ∉ TychonoffCorkscrew.gluing.K := fun hK ↦
      OnePoint.coe_ne_infty (Order.succ α) hK
    have hslot0 : TychonoffCorkscrew.gluing.slot 0 (pt α) = 0 := by
      simp only [DoubleJones.Data.slot, hnotH, ↓reduceIte, hnotK]
    rw [isOpen_coinduced]
    have hpre : TychonoffCorkscrew.gluing.quotient ⁻¹' W α = {.layer 0 (pt α)} := by
      ext r
      cases r with
      | neg => simp only [DoubleJones.Data.chart, mem_preimage, DoubleJones.Data.quotient,
          mem_singleton_iff, reduceCtorEq, W]
      | pos => simp only [DoubleJones.Data.chart, mem_preimage, DoubleJones.Data.quotient,
          mem_singleton_iff, reduceCtorEq, W]
      | layer n y =>
        simp only [mem_preimage, mem_singleton_iff, W, DoubleJones.Data.quotient,
          DoubleJones.Data.chart, DoubleJones.Space.point.injEq]
        constructor
        · rintro ⟨hslot, rfl⟩
          have hn : TychonoffCorkscrew.gluing.slot n (pt α) = n := by
            simp only [DoubleJones.Data.slot, hnotH, ↓reduceIte, hnotK]
          rw [hn, hslot0] at hslot; rw [hslot]
        · intro h; cases h; exact ⟨rfl, rfl⟩
    rw [hpre, DoubleJones.Raw.isOpen_iff]
    refine ⟨fun n ↦ ?_, (fun h ↦ by simp at h), (fun h ↦ by simp at h)⟩
    by_cases hn : n = 0
    · subst hn
      have hpre0 : DoubleJones.Raw.layer (0 : ℤ) ⁻¹' ({.layer 0 (pt α)} : Set _) = {pt α} := by
        ext y; simp only [mem_preimage, mem_singleton_iff, DoubleJones.Raw.layer.injEq, true_and]
      rw [hpre0]; exact hpt_open α
    · have hpre0 : DoubleJones.Raw.layer n ⁻¹' ({.layer 0 (pt α)} : Set _) = ∅ := by
        ext y; simp only [mem_preimage, mem_singleton_iff, DoubleJones.Raw.layer.injEq, hn,
            false_and, mem_empty_iff_false]
      rw [hpre0]; exact isOpen_empty
  let U (α : OmegaOne) : Set CorkscrewDispersionTreeRudin := nodeHull (Node.base b₀) (W α)
  have hU_open (α : OmegaOne) : IsOpen (U α) := by
    have hcl := isClopen_nodeHull (Node.base b₀) (hW_clopen α)
      (by intro h; cases h) (by intro h; cases h)
    have hsub : U α ⊆ ({.apex}ᶜ : Set CorkscrewDispersionTreeRudin) := by
      intro z hz hEq; subst hEq; exact hz
    have heq : ((↑) : ({.apex}ᶜ : Set CorkscrewDispersionTreeRudin) →
        CorkscrewDispersionTreeRudin) ''
        (((↑) : ({.apex}ᶜ : Set CorkscrewDispersionTreeRudin) →
          CorkscrewDispersionTreeRudin) ⁻¹' U α) = U α :=
      Subtype.image_preimage_coe _ _ ▸ inter_eq_right.mpr hsub
    rw [← heq]
    exact (isClosed_singleton.isOpen_compl.isOpenEmbedding_subtypeVal).isOpenMap _ hcl.isOpen
  have hU_mem (α : OmegaOne) :
      copy (Node.base b₀) (TychonoffCorkscrew.gluing.chart 0 (pt α)) ∈ U α := by
    change ∃ k y, CorkscrewDispersionTree.childStep (Node.base b₀)
      (Node.child (Node.base b₀) (TychonoffCorkscrew.gluing.slot 0 (pt α)) (pt α)) =
        some (k, y) ∧ DoubleJones.Space.point k y ∈ W α
    refine ⟨TychonoffCorkscrew.gluing.slot 0 (pt α), pt α, ?_, rfl⟩
    simp only [CorkscrewDispersionTree.childStep, ↓reduceIte]
  have hU_disj : Pairwise fun α β : OmegaOne ↦ Disjoint (U α) (U β) := by
    intro α β hne
    rw [Set.disjoint_left]
    intro z hzα hzβ
    cases z with
    | apex => exact hzα
    | node u =>
      obtain ⟨k₁, y₁, h1, hw1⟩ := hzα
      obtain ⟨k₂, y₂, h2, hw2⟩ := hzβ
      rw [h1] at h2
      rcases Prod.mk.inj (Option.some.inj h2) with ⟨rfl, rfl⟩
      exact hne (hpt_inj ((TychonoffCorkscrew.closedEmbedding_chart 0).injective
        (hw1.symm.trans hw2)))
  have hU_inj : Function.Injective U := fun α β heq ↦ by
    by_contra hne
    exact Set.disjoint_left.mp (hU_disj hne) (hU_mem α) (heq ▸ hU_mem α)
  have hSc : (range U).Countable := hccc (range U)
    (by rintro _ ⟨α, rfl⟩; exact ⟨hU_open α, ⟨_, hU_mem α⟩⟩)
    (by rintro _ ⟨α, rfl⟩ _ ⟨β, rfl⟩ hne; exact hU_disj fun h ↦ hne (h ▸ rfl))
  exact (not_countable (α := OmegaOne)) (countable_univ_iff.mp (by
    have hpre := hSc.preimage hU_inj
    rwa [preimage_range] at hpre))

/-- `CorkscrewDispersionTreeRudin` is meagre (not of second category). -/
theorem cdtRudin_not_secondCategory :
    ¬¬IsMeagre (univ : Set CorkscrewDispersionTreeRudin) := by
  rw [not_not]
  have huniv : (univ : Set CorkscrewDispersionTreeRudin) =
      {.apex} ∪ range (base (B := RudinDowker.Space)) ∪
        ⋃ n : ℤ, range (bandMap (B := RudinDowker.Space) n) := by
    ext z
    simp only [mem_univ, mem_union, mem_singleton_iff, mem_range, mem_iUnion, true_iff]
    cases z with
    | apex => exact Or.inl (Or.inl rfl)
    | node w =>
      cases w with
      | base u => exact Or.inl (Or.inr ⟨u, rfl⟩)
      | child p k y =>
        obtain ⟨m, hm⟩ : ∃ m : ℤ, TychonoffCorkscrew.gluing.slot m y = k := by
          by_cases hH : y ∈ TychonoffCorkscrew.gluing.H
          · exact ⟨2 * k, by simp [DoubleJones.Data.slot, hH]⟩
          · by_cases hK : y ∈ TychonoffCorkscrew.gluing.K
            · exact ⟨2 * k, by simp only [DoubleJones.Data.slot, hH, ↓reduceIte, hK]; omega⟩
            · exact ⟨k, by simp only [DoubleJones.Data.slot, hH, ↓reduceIte, hK]⟩
        exact Or.inr ⟨m, ⟨p, y⟩, by simp only [bandMap, copy, DoubleJones.Data.chart, hm]⟩
  rw [huniv]
  have hapex : IsMeagre ({.apex} : Set CorkscrewDispersionTreeRudin) := by
    refine (isNowhereDense_of_closed_interior_empty isClosed_singleton ?_).isMeagre
    ext z; simp only [mem_empty_iff_false, iff_false]; intro hz
    have hxz : z = .apex := interior_subset hz
    subst hxz
    have hopen : IsOpen ({.apex} : Set CorkscrewDispersionTreeRudin) := by
      have heq : interior ({.apex} : Set CorkscrewDispersionTreeRudin) = {.apex} :=
        Subset.antisymm interior_subset (singleton_subset_iff.mpr hz)
      rw [← heq]; exact isOpen_interior
    have hclopen : IsClopen ({.apex} : Set CorkscrewDispersionTreeRudin) :=
      ⟨isClosed_singleton, hopen⟩
    have hpre := CorkscrewDispersionTreeRudin.preconnectedSpace
    rcases isClopen_iff.mp hclopen with h0 | huniv'
    · exact (singleton_nonempty _).ne_empty h0
    · obtain ⟨w, hwz⟩ := exists_ne (CorkscrewDispersionTree.apex : CorkscrewDispersionTreeRudin)
      exact hwz (huniv'.symm ▸ trivial : w ∈ ({.apex} : Set CorkscrewDispersionTreeRudin))
  let y₀ : DeletedTychonoffPlank :=
    ⟨(((⊥ : OmegaOne) : OnePoint OmegaOne), ((0 : ℕ) : OnePoint ℕ)), fun h ↦
      OnePoint.coe_ne_infty (0 : ℕ) (congrArg Prod.snd h)⟩
  have hbase : IsMeagre (range (base (B := RudinDowker.Space))) := by
    refine (isNowhereDense_of_closed_interior_empty
      (isClosedEmbedding_base (B := RudinDowker.Space)).isClosed_range ?_).isMeagre
    ext z; simp only [mem_empty_iff_false, iff_false]; intro hz
    obtain ⟨b, rfl⟩ := interior_subset hz
    have hopen_copy : IsOpen (copy (Node.base b) ⁻¹'
        interior (range (base (B := RudinDowker.Space)))) :=
      isOpen_interior.preimage (CorkscrewDispersionTree.continuous_copy (Node.base b))
    have hraw : IsOpen (TychonoffCorkscrew.gluing.quotient ⁻¹'
        (copy (Node.base b) ⁻¹' interior (range (base (B := RudinDowker.Space))))) :=
      isOpen_coinduced.mp hopen_copy
    obtain ⟨M, hM⟩ := (DoubleJones.Raw.isOpen_iff.mp hraw).2.1 hz
    obtain ⟨b', hb'⟩ := interior_subset (hM M le_rfl y₀)
    cases hb'
  refine (hapex.union hbase).union (isMeagre_iUnion fun n ↦ ?_)
  refine (isNowhereDense_of_closed_interior_empty
    (closedEmbedding_bandMap (B := RudinDowker.Space) n).isClosed_range ?_).isMeagre
  ext z; simp only [mem_empty_iff_false, iff_false]; intro hz
  obtain ⟨⟨p, y⟩, hpy⟩ := interior_subset hz
  let w : Node RudinDowker.Space := Node.child p (TychonoffCorkscrew.gluing.slot n y) y
  have hzw : copy w DoubleJones.Space.neg = z := hpy
  have hopen_copy : IsOpen (copy w ⁻¹'
      interior (range (bandMap (B := RudinDowker.Space) n))) :=
    isOpen_interior.preimage (CorkscrewDispersionTree.continuous_copy w)
  have hneg_mem : DoubleJones.Space.neg ∈
      copy w ⁻¹' interior (range (bandMap (B := RudinDowker.Space) n)) := by
    change copy w DoubleJones.Space.neg ∈ interior (range (bandMap (B := RudinDowker.Space) n))
    exact hzw.symm ▸ hz
  have hraw : IsOpen (TychonoffCorkscrew.gluing.quotient ⁻¹'
      (copy w ⁻¹' interior (range (bandMap (B := RudinDowker.Space) n)))) :=
    isOpen_coinduced.mp hopen_copy
  obtain ⟨M, hM⟩ := (DoubleJones.Raw.isOpen_iff.mp hraw).2.1 hneg_mem
  let m : ℤ := min (M - 1) (n - 2)
  have hmM : m ≤ M := (min_le_left _ _).trans (by omega)
  obtain ⟨⟨p', y'⟩, heq⟩ := interior_subset (hM m hmM y₀)
  have hslot_eq : TychonoffCorkscrew.gluing.slot n y' = TychonoffCorkscrew.gluing.slot m y₀ ∧
      y' = y₀ := by
    have hnode : Node.child p' (TychonoffCorkscrew.gluing.slot n y') y' =
        Node.child w (TychonoffCorkscrew.gluing.slot m y₀) y₀ := by
      simpa only [Node.child.injEq, bandMap, copy, DoubleJones.Data.chart,
          DoubleJones.Data.quotient, CorkscrewDispersionTree.node.injEq] using heq
    exact ⟨(Node.child.inj hnode).2.1, (Node.child.inj hnode).2.2⟩
  have hnotH : y₀ ∉ TychonoffCorkscrew.gluing.H := fun hH ↦ OnePoint.coe_ne_infty (0 : ℕ) hH
  have hnotK : y₀ ∉ TychonoffCorkscrew.gluing.K := fun hK ↦
    OnePoint.coe_ne_infty (⊥ : OmegaOne) hK
  have hsm : TychonoffCorkscrew.gluing.slot m y₀ = m := by
    simp only [DoubleJones.Data.slot, hnotH, ↓reduceIte, hnotK]
  have hsn : TychonoffCorkscrew.gluing.slot n y₀ = n := by
    simp only [DoubleJones.Data.slot, hnotH, ↓reduceIte, hnotK]
  have hmn : m ≤ n - 2 := min_le_right _ _
  rw [hslot_eq.2, hsn, hsm] at hslot_eq
  omega

end CorkscrewDispersionTreeRudin

/-! ### 14. `FedorchukSpine.Space` -/

section FedorchukSpineClosures

open OrdinalCombinatorics

private theorem fedorchuk_card_le_two_to_c (d : Diamond) :
    #(Fedorchuk.Space d) ≤ 2 ^ 𝔠 := by
  have : SeparableSpace (univ : Set (Fedorchuk.Space d)) :=
    HereditarilySeparableSpace.out univ
  have : SeparableSpace (Fedorchuk.Space d) :=
    (Homeomorph.Set.univ (Fedorchuk.Space d)).surjective.denseRange.separableSpace
      (Homeomorph.Set.univ (Fedorchuk.Space d)).continuous
  obtain ⟨D, hDc, hDd⟩ := TopologicalSpace.exists_countable_dense (Fedorchuk.Space d)
  let regOpen (x : Fedorchuk.Space d) : Set (Set (Fedorchuk.Space d)) :=
    {U | IsOpen U ∧ x ∈ U}
  have hinj : Function.Injective (fun x : Fedorchuk.Space d ↦
      {S : Set D | x ∈ closure ((Subtype.val : D → Fedorchuk.Space d) '' S)}) := by
    intro x y hxy
    by_contra hne
    obtain ⟨U, V, hUo, hVo, hxU, hyV, hUV⟩ := t2_separation hne
    let S : Set D := Subtype.val ⁻¹' U
    have hxS : x ∈ closure ((Subtype.val : D → Fedorchuk.Space d) '' S) := by
      rw [mem_closure_iff]
      intro W hWo hxW
      obtain ⟨z, ⟨hzW, hzU⟩, hzD⟩ := hDd.inter_open_nonempty (W ∩ U) (hWo.inter hUo) ⟨x, hxW, hxU⟩
      exact ⟨z, hzW, ⟨z, hzD⟩, hzU, rfl⟩
    have hyS : y ∈ closure ((Subtype.val : D → Fedorchuk.Space d) '' S) := by
      dsimp only at hxy
      have : S ∈ {S : Set D | x ∈ closure ((Subtype.val : D → Fedorchuk.Space d) '' S)} := hxS
      rwa [hxy] at this
    obtain ⟨z, hzV, ⟨w, hwU, rfl⟩⟩ := mem_closure_iff.mp hyS V hVo hyV
    exact Set.disjoint_left.mp hUV hwU hzV
  have hDle : #D ≤ ℵ₀ := Cardinal.mk_le_aleph0_iff.mpr hDc.to_subtype
  calc #(Fedorchuk.Space d) ≤ #(Set (Set D)) := Cardinal.mk_le_of_injective hinj
    _ = (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ #D) := by rw [Cardinal.mk_set, Cardinal.mk_set]
    _ ≤ (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ ℵ₀) :=
        Cardinal.power_le_power_left (by norm_num)
          (Cardinal.power_le_power_left (by norm_num) hDle)
    _ = 2 ^ 𝔠 := by rw [Cardinal.two_power_aleph0]

/-- `FedorchukSpine.Space d` has cardinality at most `2^𝔠`. -/
theorem fedorchukSpine_card_le_two_to_c (d : Diamond) :
    #(FedorchukSpine.Space d) ≤ 2 ^ 𝔠 := by
  have hF : #(Fedorchuk.Space d) ≤ 2 ^ 𝔠 := fedorchuk_card_le_two_to_c d
  have hP : #(PuncturedFedorchuk.Space d) ≤ 2 ^ 𝔠 := (Cardinal.mk_subtype_le _).trans hF
  have hQ : #(CollapsedSpine.Space (FedorchukSpine.chosen d) (PuncturedFedorchuk.point d)) ≤
      #(PuncturedFedorchuk.Space d × Fedorchuk.Space d) :=
    Cardinal.mk_le_of_surjective fun z ↦
      ⟨(z.base, z.height), CollapsedSpine.collapse_coords _ _ z⟩
  have h2c : ℵ₀ ≤ (2 : Cardinal.{0}) ^ 𝔠 :=
    Cardinal.aleph0_le_continuum.trans (Cardinal.cantor 𝔠).le
  have hprod : #(PuncturedFedorchuk.Space d × Fedorchuk.Space d) ≤ 2 ^ 𝔠 := by
    rw [Cardinal.mk_prod, Cardinal.lift_uzero, Cardinal.lift_uzero]
    exact (mul_le_mul' hP hF).trans_eq (Cardinal.mul_eq_self h2c)
  have h1 : #(FedorchukSpine.Space d) =
      #(CollapsedSpine.Space (FedorchukSpine.chosen d) (PuncturedFedorchuk.point d)) + 1 := by
    change #(Option _) = _
    rw [Cardinal.mk_option]
  rw [h1]
  exact (add_le_add (hQ.trans hprod) le_rfl).trans
    (by rw [Cardinal.add_eq_left h2c (Cardinal.one_le_aleph0.trans h2c)])

private theorem fedorchuk_le_fedorchukSpine (d : Diamond) :
    #(Fedorchuk.Space d) ≤ #(FedorchukSpine.Space d) := by
  classical
  have hP : #(PuncturedFedorchuk.Space d) + 1 = #(Fedorchuk.Space d) := by
    let e : PuncturedFedorchuk.Space d ⊕ Unit ≃ Fedorchuk.Space d :=
      { toFun := Sum.elim Subtype.val (fun _ ↦ PuncturedFedorchuk.point d)
        invFun := fun x ↦ if hx : x = PuncturedFedorchuk.point d then .inr () else .inl ⟨x, hx⟩
        left_inv := by
          rintro (⟨x, hx⟩ | ⟨⟩)
          · simp only [Sum.elim_inl, mem_compl_singleton_iff.mp hx, ↓reduceDIte]
          · simp only [Sum.elim_inr, ↓reduceDIte]
        right_inv := fun x ↦ by by_cases hx : x = PuncturedFedorchuk.point d <;> simp [hx] }
    simpa only [mk_sum, lift_eq_id, id_eq, mk_fintype, Fintype.card_unique,
        Nat.cast_one] using Cardinal.mk_congr e
  have hinf : ℵ₀ ≤ #(PuncturedFedorchuk.Space d) := by
    by_contra hlt; push Not at hlt
    have hfin : #(Fedorchuk.Space d) < ℵ₀ := by
      rw [← hP]; exact Cardinal.add_lt_aleph0 hlt Cardinal.one_lt_aleph0
    exact Fedorchuk.not_finite d (Cardinal.lt_aleph0_iff_finite.mp hfin)
  have hPeq : #(PuncturedFedorchuk.Space d) = #(Fedorchuk.Space d) := by
    rw [← hP, Cardinal.add_eq_left hinf (Cardinal.one_le_aleph0.trans hinf)]
  rw [← hPeq]
  obtain ⟨q, hq⟩ := exists_ne (PuncturedFedorchuk.point d)
  refine Cardinal.mk_le_of_injective
    (f := fun y : PuncturedFedorchuk.Space d ↦
      (OnePoint.some (CollapsedSpine.collapse (FedorchukSpine.chosen d)
        (PuncturedFedorchuk.point d) (y, q)) : FedorchukSpine.Space d)) fun a b hab ↦ ?_
  have h1 := OnePoint.coe_injective hab
  have h2 := congrArg CollapsedSpine.Space.base h1
  simpa only [CollapsedSpine.collapse, hq, ↓reduceIte] using h2

/-- `FedorchukSpine.Space d` does not have cardinality `𝔠`. -/
theorem fedorchukSpine_not_card_eq_c (d : Diamond) :
    ¬(#(FedorchukSpine.Space d) = 𝔠) := fun h ↦
  Fedorchuk.not_cardinalityAtMostContinuum (h := d) ((fedorchuk_le_fedorchukSpine d).trans h.le)

/-- `FedorchukSpine.Space d` does not have cardinality less than `𝔠`. -/
theorem fedorchukSpine_not_card_lt_c (d : Diamond) :
    ¬(#(FedorchukSpine.Space d) < 𝔠) := fun h ↦
  Fedorchuk.not_cardinalityAtMostContinuum (h := d) ((fedorchuk_le_fedorchukSpine d).trans h.le)

/-- `FedorchukSpine.Space d` is separable. -/
theorem fedorchukSpine_separableSpace (d : Diamond) :
    SeparableSpace (FedorchukSpine.Space d) := by
  have : SeparableSpace (univ : Set (Fedorchuk.Space d)) :=
    HereditarilySeparableSpace.out univ
  have : SeparableSpace (Fedorchuk.Space d) :=
    (Homeomorph.Set.univ (Fedorchuk.Space d)).surjective.denseRange.separableSpace
      (Homeomorph.Set.univ (Fedorchuk.Space d)).continuous
  have : SeparableSpace (univ : Set (PuncturedFedorchuk.Space d)) :=
    HereditarilySeparableSpace.out univ
  have : SeparableSpace (PuncturedFedorchuk.Space d) :=
    (Homeomorph.Set.univ (PuncturedFedorchuk.Space d)).surjective.denseRange.separableSpace
      (Homeomorph.Set.univ (PuncturedFedorchuk.Space d)).continuous
  have hsurj : Function.Surjective (CollapsedSpine.collapse (FedorchukSpine.chosen d)
      (PuncturedFedorchuk.point d)) :=
    fun z ↦ ⟨(z.base, z.height), CollapsedSpine.collapse_coords _ _ z⟩
  have : SeparableSpace (CollapsedSpine.Space (FedorchukSpine.chosen d)
      (PuncturedFedorchuk.point d)) :=
    hsurj.denseRange.separableSpace (CollapsedSpine.continuous_collapse _ _)
  obtain ⟨E, hEc, hEd⟩ := TopologicalSpace.exists_countable_dense
    (CollapsedSpine.Space (FedorchukSpine.chosen d) (PuncturedFedorchuk.point d))
  refine ⟨⟨insert OnePoint.infty ((OnePoint.some : _ → FedorchukSpine.Space d) '' E),
    (hEc.image _).insert _, ?_⟩⟩
  refine dense_iff_inter_open.mpr fun U hUo ⟨x, hxU⟩ ↦ ?_
  by_cases hinf : OnePoint.infty ∈ U
  · exact ⟨OnePoint.infty, hinf, Or.inl rfl⟩
  · obtain ⟨p, rfl⟩ := OnePoint.ne_infty_iff_exists.mp (fun h ↦ hinf (h ▸ hxU))
    have hpre : IsOpen ((OnePoint.some : _ → FedorchukSpine.Space d) ⁻¹' U) :=
      hUo.preimage OnePoint.continuous_coe
    obtain ⟨q, hqU, hqE⟩ := hEd.inter_open_nonempty _ hpre ⟨p, hxU⟩
    exact ⟨OnePoint.some q, hqU, Or.inr ⟨q, hqE, rfl⟩⟩

private theorem fedorchukSpine_isOpenEmbedding_offSpine (d : Diamond) :
    IsOpenEmbedding (fun p : PuncturedFedorchuk.Space d × PuncturedFedorchuk.Space d ↦
      (OnePoint.some (CollapsedSpine.collapse (FedorchukSpine.chosen d)
        (PuncturedFedorchuk.point d) (p.1, p.2.val)) : FedorchukSpine.Space d)) := by
  let y₀ := FedorchukSpine.chosen d
  let p₀ := PuncturedFedorchuk.point d
  let f : PuncturedFedorchuk.Space d × PuncturedFedorchuk.Space d →
      CollapsedSpine.Space y₀ p₀ := fun q ↦ CollapsedSpine.collapse y₀ p₀ (q.1, q.2.val)
  have hf_cont : Continuous f :=
    (CollapsedSpine.continuous_collapse y₀ p₀).comp
      (continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd))
  have hf_inj : Function.Injective f := by
    intro a b hab
    have hb := congrArg CollapsedSpine.Space.base hab
    have hh := congrArg CollapsedSpine.Space.height hab
    have ha2 : a.2.val ≠ p₀ := a.2.property
    have hb2 : b.2.val ≠ p₀ := b.2.property
    simp only [f, CollapsedSpine.collapse, ha2, hb2, ↓reduceIte] at hb hh
    exact Prod.ext hb (Subtype.ext hh)
  have hf_open : IsOpenMap f := by
    intro U hUo
    apply isOpen_coinduced.mpr
    have heq : CollapsedSpine.collapse y₀ p₀ ⁻¹' (f '' U) =
        (fun q : PuncturedFedorchuk.Space d × PuncturedFedorchuk.Space d ↦
          (q.1, q.2.val)) '' U := by
      ext ⟨y, k⟩
      constructor
      · rintro ⟨⟨y', k'⟩, hU, heq⟩
        have hh := congrArg CollapsedSpine.Space.height heq
        simp only [f, CollapsedSpine.collapse] at hh
        have hk : k ≠ p₀ := hh ▸ k'.property
        have hk' : k'.val ≠ p₀ := k'.property
        have hb := congrArg CollapsedSpine.Space.base heq
        simp only [f, CollapsedSpine.collapse, hk, hk', ↓reduceIte] at hb
        exact ⟨(y', k'), hU, Prod.ext hb hh⟩
      · rintro ⟨⟨y', k'⟩, hU, heq⟩
        rcases Prod.mk.inj heq with ⟨rfl, rfl⟩
        exact ⟨(y', k'), hU, rfl⟩
    rw [heq]
    exact (IsOpenEmbedding.id.prodMap
      isClosed_singleton.isOpen_compl.isOpenEmbedding_subtypeVal).isOpenMap U hUo
  exact OnePoint.isOpenEmbedding_coe.comp
    (IsOpenEmbedding.of_continuous_injective_isOpenMap hf_cont hf_inj hf_open)

/-- `FedorchukSpine.Space d` is totally disconnected. -/
theorem fedorchukSpine_totallyDisconnectedSpace (d : Diamond) :
    TotallyDisconnectedSpace (FedorchukSpine.Space d) := by
  let y₀ := FedorchukSpine.chosen d
  let p₀ := PuncturedFedorchuk.point d
  have hoff := fedorchukSpine_isOpenEmbedding_offSpine d
  have hB : IsTopologicalBasis {U : Set (Fedorchuk.Space d) | IsClopen U} :=
    zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mp inferInstance
  have hsep_off : ∀ (a b : PuncturedFedorchuk.Space d) (z : FedorchukSpine.Space d),
      z ≠ OnePoint.some (CollapsedSpine.collapse y₀ p₀ (a, b.val)) →
      ∃ W : Set (FedorchukSpine.Space d), IsClopen W ∧
        OnePoint.some (CollapsedSpine.collapse y₀ p₀ (a, b.val)) ∈ W ∧ z ∉ W := by
    intro a b z hz
    have hcomp_clopen : ∀ (x : PuncturedFedorchuk.Space d) (U : Set (PuncturedFedorchuk.Space d)),
        IsOpen U → x ∈ U →
        ∃ K : Set (PuncturedFedorchuk.Space d), IsClopen K ∧ IsCompact K ∧ x ∈ K ∧ K ⊆ U := by
      intro x U hUo hxU
      obtain ⟨V, hVo, rfl⟩ := isOpen_induced_iff.mp hUo
      have hopen : IsOpen (V \ {p₀}) := hVo.sdiff isClosed_singleton
      have hxV : x.val ∈ V \ {p₀} := ⟨hxU, x.property⟩
      obtain ⟨C, hCcl, hxC, hCV⟩ := hB.exists_subset_of_mem_open hxV hopen
      have hK_clopen : IsClopen ((Subtype.val : PuncturedFedorchuk.Space d →
          Fedorchuk.Space d) ⁻¹' C) :=
        ⟨hCcl.isClosed.preimage continuous_subtypeVal,
          hCcl.isOpen.preimage continuous_subtypeVal⟩
      have hK_comp : IsCompact ((Subtype.val : PuncturedFedorchuk.Space d →
          Fedorchuk.Space d) ⁻¹' C) := by
        rw [IsEmbedding.subtypeVal.isCompact_iff]
        have heq : (Subtype.val : PuncturedFedorchuk.Space d → Fedorchuk.Space d) ''
            (Subtype.val ⁻¹' C) = C := by
          ext w; constructor
          · rintro ⟨u, hu, rfl⟩; exact hu
          · intro hw; exact ⟨⟨w, (hCV hw).2⟩, hw, rfl⟩
        rw [heq]; exact hCcl.isClosed.isCompact
      exact ⟨_, hK_clopen, hK_comp, hxC, fun u hu ↦ (hCV hu).1⟩
    let p := (a, b)
    have hopen : IsOpen ((fun q : PuncturedFedorchuk.Space d × PuncturedFedorchuk.Space d ↦
        (OnePoint.some (CollapsedSpine.collapse y₀ p₀ (q.1, q.2.val)) :
          FedorchukSpine.Space d)) ⁻¹' {z}ᶜ) :=
      isClosed_singleton.isOpen_compl.preimage hoff.continuous
    have hp_mem : p ∈ (fun q : PuncturedFedorchuk.Space d × PuncturedFedorchuk.Space d ↦
        (OnePoint.some (CollapsedSpine.collapse y₀ p₀ (q.1, q.2.val)) :
          FedorchukSpine.Space d)) ⁻¹' {z}ᶜ := Ne.symm hz
    obtain ⟨U₁, U₂, hU₁o, hU₂o, haU₁, hbU₂, hUsub⟩ := isOpen_prod_iff.mp hopen a b hp_mem
    obtain ⟨K₁, hK₁cl, hK₁c, haK₁, hK₁U⟩ := hcomp_clopen a U₁ hU₁o haU₁
    obtain ⟨K₂, hK₂cl, hK₂c, hbK₂, hK₂U⟩ := hcomp_clopen b U₂ hU₂o hbU₂
    let f := fun q : PuncturedFedorchuk.Space d × PuncturedFedorchuk.Space d ↦
      (OnePoint.some (CollapsedSpine.collapse y₀ p₀ (q.1, q.2.val)) : FedorchukSpine.Space d)
    have hWo : IsOpen (f '' (K₁ ×ˢ K₂)) := hoff.isOpenMap _ (hK₁cl.isOpen.prod hK₂cl.isOpen)
    have hWc : IsClosed (f '' (K₁ ×ˢ K₂)) :=
      (FedorchukSpine.kcSpace d).isClosed_of_isCompact _ ((hK₁c.prod hK₂c).image hoff.continuous)
    refine ⟨f '' (K₁ ×ˢ K₂), ⟨hWc, hWo⟩, ⟨(a, b), ⟨haK₁, hbK₂⟩, rfl⟩, ?_⟩
    rintro ⟨q, ⟨hq1, hq2⟩, hqz⟩
    exact hUsub ⟨hK₁U hq1, hK₂U hq2⟩ hqz
  refine ⟨fun s _ hs x hx y hy ↦ ?_⟩
  by_contra hxy
  have hnot_off : ∀ w ∈ s, ∀ a b : PuncturedFedorchuk.Space d,
      w ≠ OnePoint.some (CollapsedSpine.collapse y₀ p₀ (a, b.val)) := by
    intro w hws a b hweq
    subst hweq
    obtain ⟨u, hus, huw⟩ : ∃ u ∈ s,
        u ≠ OnePoint.some (CollapsedSpine.collapse y₀ p₀ (a, b.val)) := by
      by_cases hwx : OnePoint.some (CollapsedSpine.collapse y₀ p₀ (a, b.val)) = x
      · exact ⟨y, hy, hwx ▸ Ne.symm hxy⟩
      · exact ⟨x, hx, Ne.symm hwx⟩
    obtain ⟨W, hWcl, hwW, huW⟩ := hsep_off a b u huw
    obtain ⟨v, -, hv1, hv2⟩ := hs W Wᶜ hWcl.isOpen hWcl.isClosed.isOpen_compl
      (fun v _ ↦ em (v ∈ W)) ⟨_, hws, hwW⟩ ⟨u, hus, huW⟩
    exact hv2 hv1
  have hsub2 : s ⊆ {OnePoint.infty, OnePoint.some (CollapsedSpine.apex y₀ p₀)} := by
    intro w hws
    cases w using OnePoint.rec with
    | infty => exact Or.inl rfl
    | coe q =>
      by_cases hq : q.height = p₀
      · exact Or.inr (congrArg OnePoint.some (CollapsedSpine.Space.ext (q.spine hq) hq))
      · exfalso
        have hqeq : q = CollapsedSpine.collapse y₀ p₀ (q.base, q.height) :=
          (CollapsedSpine.collapse_coords y₀ p₀ q).symm
        exact hnot_off _ hws q.base ⟨q.height, hq⟩ (congrArg OnePoint.some hqeq)
  have hfin : s.Finite := ((finite_singleton _).insert _).subset hsub2
  have : T1Space (FedorchukSpine.Space d) :=
    ⟨fun w ↦ (FedorchukSpine.kcSpace d).isClosed_of_isCompact _ isCompact_singleton⟩
  have hcl : IsClosed ({x} : Set (FedorchukSpine.Space d)) := isClosed_singleton
  have hcl2 : IsClosed (s \ {x}) := (hfin.subset sdiff_subset).isClosed
  obtain ⟨v, hvs, hv1, hv2⟩ := hs (s \ {x})ᶜ ({x}ᶜ) hcl2.isOpen_compl hcl.isOpen_compl
    (fun v _ ↦ by
      by_cases hvx : v = x
      · exact Or.inl fun h ↦ h.2 hvx
      · exact Or.inr hvx)
    ⟨x, hx, fun h ↦ h.2 rfl⟩ ⟨y, hy, Ne.symm hxy⟩
  exact hv1 ⟨hvs, hv2⟩

/-- `FedorchukSpine.Space d` is not locally connected. -/
theorem fedorchukSpine_not_locallyConnectedSpace (d : Diamond) :
    ¬LocallyConnectedSpace (FedorchukSpine.Space d) := by
  intro hlc
  have : TotallyDisconnectedSpace (FedorchukSpine.Space d) :=
    fedorchukSpine_totallyDisconnectedSpace d
  have hdisc : DiscreteTopology (FedorchukSpine.Space d) := by
    rw [discreteTopology_iff_isOpen_singleton]
    intro x
    have hcomp : connectedComponent x = {x} :=
      Subset.antisymm (totallyDisconnectedSpace_iff_connectedComponent_singleton.mp inferInstance x
        ▸ Subset.rfl) (singleton_subset_iff.mpr mem_connectedComponent)
    rw [← hcomp]
    exact isOpen_connectedComponent
  exact FedorchukSpine.not_t2Space d inferInstance

/-- `FedorchukSpine.Space d` is not extremally disconnected. -/
theorem fedorchukSpine_not_extremallyDisconnected (d : Diamond) :
    ¬ExtremallyDisconnected (FedorchukSpine.Space d) := by
  classical
  intro hed
  have hoff := fedorchukSpine_isOpenEmbedding_offSpine d
  have : ExtremallyDisconnected (PuncturedFedorchuk.Space d × PuncturedFedorchuk.Space d) :=
    ⟨fun U hUo ↦ by
      have h1 : IsOpen (closure ((fun p : PuncturedFedorchuk.Space d ×
          PuncturedFedorchuk.Space d ↦ (OnePoint.some (CollapsedSpine.collapse
          (FedorchukSpine.chosen d) (PuncturedFedorchuk.point d) (p.1, p.2.val)) :
          FedorchukSpine.Space d)) '' U)) := hed.open_closure _ (hoff.isOpenMap U hUo)
      have heq := hoff.isInducing.closure_eq_preimage_closure_image U
      rw [heq]
      exact h1.preimage hoff.continuous⟩
  have : ExtremallyDisconnected (PuncturedFedorchuk.Space d) :=
    ⟨fun U hUo ↦ by
      have h1 : IsOpen (closure (U ×ˢ (univ : Set (PuncturedFedorchuk.Space d)))) :=
        ExtremallyDisconnected.open_closure _ (hUo.prod isOpen_univ)
      rw [closure_prod_eq, closure_univ] at h1
      have h2 := isOpenMap_fst _ h1
      have heq : Prod.fst '' (closure U ×ˢ (univ : Set (PuncturedFedorchuk.Space d))) =
          closure U := by
        ext x; simp only [mem_image, mem_prod, mem_univ, and_true, Prod.exists, exists_and_right,
          exists_eq_right]
        exact ⟨fun ⟨_, hx⟩ ↦ hx, fun hx ↦ ⟨FedorchukSpine.chosen d, hx⟩⟩
      rwa [heq] at h2⟩
  have : Infinite (PuncturedFedorchuk.Space d) := by
    by_contra hfin; rw [not_infinite_iff_finite] at hfin
    have hP : #(PuncturedFedorchuk.Space d) + 1 = #(Fedorchuk.Space d) := by
      let e : PuncturedFedorchuk.Space d ⊕ Unit ≃ Fedorchuk.Space d :=
        { toFun := Sum.elim Subtype.val (fun _ ↦ PuncturedFedorchuk.point d)
          invFun := fun x ↦ if hx : x = PuncturedFedorchuk.point d then .inr () else .inl ⟨x, hx⟩
          left_inv := by
            rintro (⟨x, hx⟩ | ⟨⟩)
            · simp only [Sum.elim_inl, mem_compl_singleton_iff.mp hx, ↓reduceDIte]
            · simp only [Sum.elim_inr, ↓reduceDIte]
          right_inv := fun x ↦ by by_cases hx : x = PuncturedFedorchuk.point d <;> simp [hx] }
      simpa only [mk_sum, lift_eq_id, id_eq, mk_fintype, Fintype.card_unique,
          Nat.cast_one] using Cardinal.mk_congr e
    have hlt : #(Fedorchuk.Space d) < ℵ₀ := by
      rw [← hP]; exact Cardinal.add_lt_aleph0 (Cardinal.mk_lt_aleph0) Cardinal.one_lt_aleph0
    exact Fedorchuk.not_finite d (Cardinal.lt_aleph0_iff_finite.mp hlt)
  open DispersionFedorchukMainClosures in
  exact not_extremallyDisconnected_of_countablyCompact_zeroDim_heredSep
    (X := PuncturedFedorchuk.Space d) inferInstance

/-- `FedorchukSpine.Space d` is of second category. -/
theorem fedorchukSpine_secondCategory (d : Diamond) :
    ¬IsMeagre (univ : Set (FedorchukSpine.Space d)) := by
  have hoff := fedorchukSpine_isOpenEmbedding_offSpine d
  have : Nonempty (PuncturedFedorchuk.Space d × PuncturedFedorchuk.Space d) :=
    ⟨(FedorchukSpine.chosen d, FedorchukSpine.chosen d)⟩
  have : BaireSpace (PuncturedFedorchuk.Space d × PuncturedFedorchuk.Space d) :=
    BaireSpace.of_t2Space_locallyCompactSpace
  intro hm
  rw [isMeagre_iff_countable_union_isNowhereDense] at hm
  obtain ⟨S, hSnd, hSc, hcov⟩ := hm
  let f := fun p : PuncturedFedorchuk.Space d × PuncturedFedorchuk.Space d ↦
    (OnePoint.some (CollapsedSpine.collapse (FedorchukSpine.chosen d)
      (PuncturedFedorchuk.point d) (p.1, p.2.val)) : FedorchukSpine.Space d)
  have hdense : ∀ A ∈ S, Dense ((f ⁻¹' closure A)ᶜ) := by
    intro A hAS
    rw [dense_iff_closure_eq, closure_compl]
    have hemp : interior (f ⁻¹' closure A) = ∅ := by
      apply eq_empty_iff_forall_notMem.mpr
      intro p hp
      have hopen : IsOpen (f '' interior (f ⁻¹' closure A)) := hoff.isOpenMap _ isOpen_interior
      have hsub : f '' interior (f ⁻¹' closure A) ⊆ interior (closure A) :=
        interior_maximal (by
          rintro _ ⟨q, hq, rfl⟩
          exact (interior_subset hq : q ∈ f ⁻¹' closure A)) hopen
      rw [hSnd A hAS] at hsub
      exact hsub ⟨p, hp, rfl⟩
    rw [hemp, compl_empty]
  have hd : Dense (⋂ A ∈ S, (f ⁻¹' closure A)ᶜ) :=
    dense_biInter_of_isOpen (fun A _ ↦ (isClosed_closure.preimage hoff.continuous).isOpen_compl)
      hSc hdense
  obtain ⟨p, hp⟩ := hd.nonempty
  obtain ⟨A, hAS, hfpA⟩ := mem_sUnion.mp (hcov (mem_univ (f p)))
  exact mem_iInter₂.mp hp A hAS (subset_closure hfpA)

end FedorchukSpineClosures

/-! ### 15. `MillerDiamondCompact` -/

section MillerDiamondCompactClosures

open OrdinalCombinatorics S2MillerRefinements

/-- `MillerDiamondCompact d` has cardinality `𝔠`. -/
theorem millerDiamondCompact_card_eq_c (d : Diamond) :
    #(MillerDiamondCompact d) = 𝔠 := by
  let D := Classical.choice (Conj3ScatteredNormalZD.Diamond.exists_diamondData d)
  have hP : #(Conj3ScatteredNormalZD.SpaceOf D) ≤ 𝔠 := by
    have h1 : #(Conj3ScatteredNormalZD.SpaceOf D) ≤
        #(OrdinalCombinatorics.OmegaOne × OrdinalCombinatorics.OmegaOne × ℕ) :=
      Cardinal.mk_le_of_injective (f := fun p : Conj3ScatteredNormalZD.Point ↦
        (p.level, p.coordIdx, p.copy)) fun a b h ↦ by
        rcases a with ⟨l1, c1, k1, _⟩; rcases b with ⟨l2, c2, k2, _⟩
        simp only [Prod.mk.injEq] at h
        rcases h with ⟨rfl, rfl, rfl⟩; rfl
    have hΩ : #OrdinalCombinatorics.OmegaOne = Cardinal.aleph 1 := by
      simpa only [Nat.cast_zero, zero_add] using RudinDowker.cardinal_index 0
    have h2 : #(OrdinalCombinatorics.OmegaOne × OrdinalCombinatorics.OmegaOne × ℕ) =
        Cardinal.aleph 1 := by
      rw [Cardinal.mk_prod, Cardinal.mk_prod, hΩ, Cardinal.mk_nat,
        Cardinal.lift_uzero, Cardinal.lift_uzero, Cardinal.lift_uzero,
        Cardinal.mul_eq_left (Cardinal.aleph0_le_aleph 1) (Cardinal.aleph0_le_aleph 1)
          Cardinal.aleph0_ne_zero,
        Cardinal.mul_eq_self (Cardinal.aleph0_le_aleph 1)]
    exact h1.trans (h2.le.trans Cardinal.aleph_one_le_continuum)
  have hO : #(OnePoint (Conj3ScatteredNormalZD.SpaceOf D)) ≤ 𝔠 := by
    change #(Option _) ≤ 𝔠
    rw [Cardinal.mk_option]
    exact (add_le_add hP le_rfl).trans
      (by rw [Cardinal.add_eq_left Cardinal.aleph0_le_continuum
        (Cardinal.one_le_aleph0.trans Cardinal.aleph0_le_continuum)])
  exact CorkscrewMillerMainClosures.millerAttach_card_eq_continuum hO

/-- `MillerDiamondCompact d` is separable. -/
theorem millerDiamondCompact_separableSpace (d : Diamond) :
    SeparableSpace (MillerDiamondCompact d) :=
  CorkscrewMillerMainClosures.millerAttach_separableSpace

/-- `MillerDiamondCompact d` has a countable dispersion set. -/
theorem millerDiamondCompact_hasCountableDispersionSet (d : Diamond) :
    HasCountableDispersionSet (MillerDiamondCompact d) :=
  CorkscrewMillerMainClosures.millerAttach_hasCountableDispersionSet

/-- `MillerDiamondCompact d` is not sequentially discrete. -/
theorem millerDiamondCompact_not_sequentiallyDiscreteSpace (d : Diamond) :
    ¬SequentiallyDiscreteSpace (MillerDiamondCompact d) :=
  CorkscrewMillerMainClosures.millerAttach_not_sequentiallyDiscreteSpace

/-- `MillerDiamondCompact d` is not sequential. -/
theorem millerDiamondCompact_not_sequentialSpace (d : Diamond) :
    ¬SequentialSpace (MillerDiamondCompact d) := by
  let D := Classical.choice (Conj3ScatteredNormalZD.Diamond.exists_diamondData d)
  refine CorkscrewMillerMainClosures.millerAttach_not_sequentialSpace
    (D := OnePoint (Conj3ScatteredNormalZD.SpaceOf D)) fun hseq ↦ ?_
  let S : Set (OnePoint (Conj3ScatteredNormalZD.SpaceOf D)) :=
    range (OnePoint.some : Conj3ScatteredNormalZD.SpaceOf D → _)
  have hS_seq : IsSeqClosed S := by
    intro u x hu hux
    choose v hv using hu
    cases x using OnePoint.rec with
    | coe q => exact ⟨q, rfl⟩
    | infty =>
      exfalso
      have hcl : IsClosed (range v) := by
        rw [isClosed_iff_clusterPt]
        intro p hp
        by_contra hpv
        have hne : (OnePoint.some p : OnePoint (Conj3ScatteredNormalZD.SpaceOf D)) ≠
            OnePoint.infty := OnePoint.coe_ne_infty p
        obtain ⟨U, V, hUo, hVo, hpU, hinfV, hUV⟩ := t2_separation hne
        obtain ⟨N, hN⟩ := eventually_atTop.mp (hux.eventually (hVo.mem_nhds hinfV))
        let F : Set (Conj3ScatteredNormalZD.SpaceOf D) := v '' Iio N
        have hFcl : IsClosed F := ((finite_Iio N).image v).isClosed
        have hopen : IsOpen ((OnePoint.some ⁻¹' U) \ F) :=
          (hUo.preimage OnePoint.continuous_coe).sdiff hFcl
        have hp_mem : p ∈ (OnePoint.some ⁻¹' U) \ F :=
          ⟨hpU, fun ⟨n, _, hn⟩ ↦ hpv ⟨n, hn⟩⟩
        obtain ⟨q, ⟨hqU, hqF⟩, n, rfl⟩ :=
          (clusterPt_principal_iff.mp hp) _ (hopen.mem_nhds hp_mem)
        by_cases hn : n < N
        · exact hqF ⟨n, hn, rfl⟩
        · exact Set.disjoint_left.mp hUV hqU (hv n ▸ hN n (not_lt.mp hn))
      have hcomp : IsCompact (range v) :=
        Conj3ScatteredNormalZD.isCompact_of_isClosed_of_countable D hcl (countable_range v)
      have hopen : IsOpen ((OnePoint.some '' range v)ᶜ :
          Set (OnePoint (Conj3ScatteredNormalZD.SpaceOf D))) :=
        OnePoint.isOpen_compl_image_coe.mpr ⟨hcl, hcomp⟩
      have hinf : OnePoint.infty ∈ ((OnePoint.some '' range v)ᶜ :
          Set (OnePoint (Conj3ScatteredNormalZD.SpaceOf D))) := OnePoint.infty_notMem_image_coe
      obtain ⟨n, hn⟩ := (hux.eventually (hopen.mem_nhds hinf)).exists
      exact hn ⟨v n, mem_range_self n, hv n⟩
  have hS_closed : IsClosed S := hS_seq.isClosed
  have hopen : IsOpen (({OnePoint.infty} : Set (OnePoint (Conj3ScatteredNormalZD.SpaceOf D)))) := by
    have heq : ({OnePoint.infty} : Set (OnePoint (Conj3ScatteredNormalZD.SpaceOf D))) = Sᶜ := by
      ext z; cases z using OnePoint.rec <;> simp [S]
    rw [heq]; exact hS_closed.isOpen_compl
  have hcomp : IsCompact (univ : Set (Conj3ScatteredNormalZD.SpaceOf D)) := by
    have heq : ({OnePoint.infty} : Set (OnePoint (Conj3ScatteredNormalZD.SpaceOf D))) =
        (OnePoint.some '' univ)ᶜ := by
      ext z; cases z using OnePoint.rec <;> simp
    rw [heq] at hopen
    exact (OnePoint.isOpen_compl_image_coe.mp hopen).2
  obtain ⟨α, hα⟩ := DiamondCompact.exists_subset_belowOf_of_isCompact D hcomp
  let p : Conj3ScatteredNormalZD.Point := ⟨α, α, 0, le_rfl⟩
  exact lt_irrefl α (hα (mem_univ (p : Conj3ScatteredNormalZD.SpaceOf D)))

/-- `MillerDiamondCompact d` is Lindelöf. -/
theorem millerDiamondCompact_lindelofSpace (d : Diamond) :
    LindelofSpace (MillerDiamondCompact d) := by
  let hCH := Diamond.continuum_hypothesis d
  let D := OnePoint (Conj3ScatteredNormalZD.SpaceOf
    (Classical.choice (Conj3ScatteredNormalZD.Diamond.exists_diamondData d)))
  have h1 : IsLindelof (range (MillerAttach.old : Punctured hCH → MillerAttach hCH D)) := by
    have : SecondCountableTopology (Punctured hCH) := inferInstance
    rw [← image_univ]
    exact isLindelof_univ.image MillerAttach.isOpenEmbedding_old.continuous
  have h2 : IsLindelof (range (MillerAttach.rem : D → MillerAttach hCH D)) := by
    rw [← image_univ]
    exact isCompact_univ.isLindelof.image MillerAttach.isClosedEmbedding_rem.continuous
  have huniv : (univ : Set (MillerAttach hCH D)) =
      range (MillerAttach.old : Punctured hCH → MillerAttach hCH D) ∪
      range (MillerAttach.rem : D → MillerAttach hCH D) := by
    ext x; cases x <;> simp
  exact isLindelof_univ_iff.mp (huniv ▸ h1.union h2)

end MillerDiamondCompactClosures

/-! ### 16. `GoodManifold.Space` -/

section GoodManifoldClosures

open OrdinalCombinatorics

/-- `GoodManifold.Space h` is first countable. -/
theorem goodManifold_firstCountableTopology (h : ClubGuessingStar) :
    FirstCountableTopology (GoodManifold.Space h) := inferInstance

/-- `GoodManifold.Space h` is locally compact. -/
theorem goodManifold_locallyCompactSpace (h : ClubGuessingStar) :
    LocallyCompactSpace (GoodManifold.Space h) := inferInstance

/-- `GoodManifold.Space h` has cardinality `𝔠`. -/
theorem goodManifold_card_eq_c (h : ClubGuessingStar) :
    #(GoodManifold.Space h) = 𝔠 := by
  let D := GoodManifold.constructedStages (Classical.choice h) stationaryLevels
  apply le_antisymm
  · have hsurj : Function.Surjective (fun p : (a : GoodManifold.Index) × D.Stage a ↦
        D.unionData.inclusion p.1 p.2) := by
      intro x
      obtain ⟨a, y, rfl⟩ := D.unionData.exists_stage x
      exact ⟨⟨a, y⟩, rfl⟩
    have hstage (a : GoodManifold.Index) : #(D.Stage a) = 𝔠 := by
      rw [Cardinal.mk_congr (D.planeChart a).toEquiv, Cardinal.mk_prod, Cardinal.mk_real,
        Cardinal.lift_uzero, Cardinal.mul_eq_self Cardinal.aleph0_le_continuum]
    have hidx : #GoodManifold.Index = Cardinal.aleph 1 := by
      simpa only [Nat.cast_zero, zero_add] using RudinDowker.cardinal_index 0
    calc #D.Space ≤ #((a : GoodManifold.Index) × D.Stage a) := Cardinal.mk_le_of_surjective hsurj
      _ = Cardinal.sum (fun a : GoodManifold.Index ↦ #(D.Stage a)) := Cardinal.mk_sigma _
      _ = Cardinal.sum (fun _ : GoodManifold.Index ↦ 𝔠) := by simp_rw [hstage]
      _ = #GoodManifold.Index * 𝔠 := by simp only [sum_const, lift_eq_id, mk_toType,
          CharP.cast_eq_zero, zero_add, Ordinal.card_omega, id_eq]
      _ = Cardinal.aleph 1 * 𝔠 := by rw [hidx]
      _ ≤ 𝔠 * 𝔠 := mul_le_mul' Cardinal.aleph_one_le_continuum le_rfl
      _ = 𝔠 := Cardinal.mul_eq_self Cardinal.aleph0_le_continuum
  · have hinj : Function.Injective (D.unionData.inclusion GoodManifold.zero ∘
        (D.planeChart GoodManifold.zero).symm) :=
      (D.unionData.isOpenEmbedding_inclusion GoodManifold.zero).injective.comp
        (D.planeChart GoodManifold.zero).symm.injective
    calc 𝔠 = #(ℝ × ℝ) := by
          rw [Cardinal.mk_prod, Cardinal.mk_real, Cardinal.lift_uzero,
            Cardinal.mul_eq_self Cardinal.aleph0_le_continuum]
      _ ≤ #D.Space := Cardinal.mk_le_of_injective hinj

/-- `GoodManifold.Space h` has no countable dispersion set. -/
theorem goodManifold_not_hasCountableDispersionSet (h : ClubGuessingStar) :
    ¬HasCountableDispersionSet (GoodManifold.Space h) := by
  let D := GoodManifold.constructedStages (Classical.choice h) stationaryLevels
  rintro ⟨S, hSc, htd⟩
  let f : ℝ × ℝ → D.Space :=
    D.unionData.inclusion GoodManifold.zero ∘ (D.planeChart GoodManifold.zero).symm
  have hf_cont : Continuous f :=
    (D.unionData.continuous_inclusion GoodManifold.zero).comp
      (D.planeChart GoodManifold.zero).symm.continuous
  have hf_inj : Function.Injective f :=
    (D.unionData.isOpenEmbedding_inclusion GoodManifold.zero).injective.comp
      (D.planeChart GoodManifold.zero).symm.injective
  have hex : ∃ x : ℝ, ∀ y : ℝ, f (x, y) ∉ S := by
    by_contra hall; push Not at hall
    have hsub : (univ : Set ℝ) ⊆ Prod.fst '' (f ⁻¹' S) := by
      intro x _; obtain ⟨y, hy⟩ := hall x; exact ⟨(x, y), hy, rfl⟩
    exact not_countable (α := ℝ) (countable_univ_iff.mp
      (((hSc.preimage hf_inj).image Prod.fst).mono hsub))
  obtain ⟨x, hx⟩ := hex
  have hss := htd (range (fun y : ℝ ↦ f (x, y)))
    (by rintro _ ⟨y, rfl⟩; exact hx y)
    (by
      rw [← image_univ]
      exact isPreconnected_univ.image _
        (hf_cont.comp (continuous_const.prodMk continuous_id)).continuousOn)
  have heq := hss ⟨0, rfl⟩ ⟨1, rfl⟩
  have h01 := congrArg Prod.snd (hf_inj heq)
  norm_num at h01

/-- `GoodManifold.Space h` does not satisfy the countable chain condition. -/
theorem goodManifold_not_ccc (h : ClubGuessingStar) :
    ¬∀ S : Set (Set (GoodManifold.Space h)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro hccc
  have hlong : Continuous (fun p : GoodManifold.Space h ↦ GoodManifold.longitude p) :=
    (GoodManifold.space_control h).blowdownContinuous.fst
  let U : OmegaOne → Set (GoodManifold.Space h) := fun α ↦
    (fun p : GoodManifold.Space h ↦ GoodManifold.longitude p) ⁻¹'
      Ioo (LongRay.ofOmegaOne α) (LongRay.ofOmegaOne (Order.succ α))
  have hU_open : ∀ α, IsOpen (U α) := fun α ↦ isOpen_Ioo.preimage hlong
  have hU_ne : ∀ α, (U α).Nonempty := by
    intro α
    let half : Ico (0 : ℝ) 1 := ⟨1 / 2, by norm_num, by norm_num⟩
    let l : LongRay := toLex (α, half)
    have hl_pos : (⊥ : LongRay) < l := by
      refine Prod.Lex.lt_iff.mpr ?_
      by_cases hα : (⊥ : OmegaOne) < α
      · exact Or.inl hα
      · right
        refine ⟨le_antisymm bot_le (not_lt.mp hα), ?_⟩
        change (0 : ℝ) < 1 / 2; norm_num
    let p : GoodManifold.Space h := Sum.inl (⟨l, hl_pos⟩, ⟨1 / 2, by norm_num, by norm_num⟩)
    refine ⟨p, ?_, ?_⟩
    · change LongRay.ofOmegaOne α < l
      exact Prod.Lex.lt_iff.mpr (Or.inr ⟨rfl, by change (0 : ℝ) < 1 / 2; norm_num⟩)
    · change l < LongRay.ofOmegaOne (Order.succ α)
      exact Prod.Lex.lt_iff.mpr (Or.inl (Order.lt_succ α))
  have hU_disj : Pairwise fun α β : OmegaOne ↦ Disjoint (U α) (U β) := by
    intro α β hne
    rw [Set.disjoint_left]
    intro p hpα hpβ
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have hle : LongRay.ofOmegaOne (Order.succ α) ≤ LongRay.ofOmegaOne β :=
        LongRay.strictMono_ofOmegaOne.monotone (Order.succ_le_of_lt hlt)
      exact not_lt_of_ge hle (lt_trans hpβ.1 hpα.2)
    · have hle : LongRay.ofOmegaOne (Order.succ β) ≤ LongRay.ofOmegaOne α :=
        LongRay.strictMono_ofOmegaOne.monotone (Order.succ_le_of_lt hgt)
      exact not_lt_of_ge hle (lt_trans hpα.1 hpβ.2)
  have hU_inj : Function.Injective U := fun α β heq ↦ by
    by_contra hne
    obtain ⟨p, hp⟩ := hU_ne α
    exact Set.disjoint_left.mp (hU_disj hne) hp (heq ▸ hp)
  have hc : (range U).Countable := hccc (range U)
    (by rintro _ ⟨α, rfl⟩; exact ⟨hU_open α, hU_ne α⟩)
    (by rintro _ ⟨α, rfl⟩ _ ⟨β, rfl⟩ hne; exact hU_disj fun h ↦ hne (congrArg U h))
  exact not_countable (α := OmegaOne) (countable_univ_iff.mp (by
    have hpre := hc.preimage hU_inj
    rwa [preimage_range] at hpre))

end GoodManifoldClosures

end TopologyByExample.Theorems.MediumCluster9MainClosures
