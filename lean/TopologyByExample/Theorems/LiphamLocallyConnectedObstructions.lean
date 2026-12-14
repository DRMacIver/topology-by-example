/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.SetTheory.Cardinal.Ordinal
public import Mathlib.Topology.Compactness.SigmaCompact

/-!
# Obstructions for locally connected biconnected spaces

Every locally connected, $T_1$, nondegenerate, biconnected space is hyperconnected
(`PreirreducibleSpace`): any two disjoint nonempty open sets would contain disjoint nondegenerate
connected open subsets. Because every dense subset of a hyperconnected space is connected,
biconnectedness forces strong irresolvability obstructions:

* `subsingleton_of_firstCountable_locallyConnected_t1_biconnected`: every first-countable, locally
  connected, $T_1$, biconnected space is a subsingleton (via Hewitt's dispersion-character
  resolvability theorem).
* `hasCountableDispersionSet_of_separable_locallyConnected_t1_biconnected`: every separable,
  locally connected, $T_1$, nondegenerate, biconnected space has a countable dispersion set.
* `not_baireSpace_of_separable_locallyConnected_t1_biconnected`: every separable, locally
  connected, $T_1$, nondegenerate, biconnected space is not Baire (it contains a countable nonempty
  open subset covered by its closed nowhere-dense singletons).
* `sigmaCompactSpace_of_separable_locallyConnected_lindelof_homogeneous_t1_biconnected` and
  `not_cdh_of_separable_locallyConnected_lindelof_homogeneous_t1_biconnected`:
  adding Lindelöfness and homogeneity forces the space to be countable, hence $\sigma$-compact and
  not countable dense homogeneous.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample

universe u

section LocallyConnectedCore

variable {X : Type u} [TopologicalSpace X]

/-- In a connected $T_1$ nontrivial space, no singleton is open. -/
private theorem not_isOpen_singleton_of_connected_t1_nontrivial
    [PreconnectedSpace X] [T1Space X] [Nontrivial X] (x : X) : ¬ IsOpen ({x} : Set X) := by
  intro hopen
  have huniv : ({x} : Set X) = Set.univ :=
    (isClopen_iff.mp ⟨isClosed_singleton, hopen⟩).resolve_left (singleton_nonempty x).ne_empty
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  have ha : a ∈ ({x} : Set X) := huniv ▸ trivial
  have hb : b ∈ ({x} : Set X) := huniv ▸ trivial
  exact hab (ha.trans hb.symm)

/-- In a connected $T_1$ nontrivial space, every nonempty open set is infinite. -/
private theorem infinite_of_isOpen_nonempty [PreconnectedSpace X] [T1Space X] [Nontrivial X]
    {U : Set X} (hUo : IsOpen U) (hUne : U.Nonempty) : U.Infinite := by
  intro hfin
  obtain ⟨x, hxU⟩ := hUne
  have hcl : IsClosed (U \ {x}) := (hfin.subset sdiff_subset).isClosed
  have hx_open : IsOpen ({x} : Set X) := by
    have heq : ({x} : Set X) = U ∩ (U \ {x})ᶜ := by
      ext y
      simp only [mem_singleton_iff, mem_inter_iff, mem_compl_iff, Set.mem_sdiff]
      constructor
      · rintro rfl; exact ⟨hxU, fun h ↦ h.2 rfl⟩
      · rintro ⟨hyU, hnot⟩
        by_contra hne
        exact hnot ⟨hyU, hne⟩
    rw [heq]
    exact hUo.inter hcl.isOpen_compl
  exact not_isOpen_singleton_of_connected_t1_nontrivial x hx_open

/-- Every dense subset of a hyperconnected space is preconnected. -/
theorem isPreconnected_of_dense_of_preirreducible [PreirreducibleSpace X] {D : Set X}
    (hD : Dense D) : IsPreconnected D := by
  intro U V hUo hVo _ ⟨x, _, hxU⟩ ⟨y, _, hyV⟩
  have hUV : (U ∩ V).Nonempty := by
    have h := PreirreducibleSpace.isPreirreducible_univ U V hUo hVo
      ⟨x, mem_univ x, hxU⟩ ⟨y, mem_univ y, hyV⟩
    simpa only [univ_inter] using h
  obtain ⟨z, hzUV, hzD⟩ := dense_iff_inter_open.mp hD (U ∩ V) (hUo.inter hVo) hUV
  exact ⟨z, hzD, hzUV.1, hzUV.2⟩

/-- Every dense subset of a $T_1$ nontrivial space has at least two points. -/
private theorem not_subsingleton_of_dense [T1Space X] [Nontrivial X] {D : Set X} (hD : Dense D) :
    ¬ D.Subsingleton := by
  intro hsub
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  rcases hsub.eq_empty_or_singleton with rfl | ⟨x, rfl⟩
  · exact (dense_iff_inter_open.mp hD Set.univ isOpen_univ ⟨a, trivial⟩).elim fun _ h ↦ h.2
  · have hcl : closure ({x} : Set X) = {x} := isClosed_singleton.closure_eq
    rw [hD.closure_eq] at hcl
    have ha : a ∈ ({x} : Set X) := hcl.symm ▸ trivial
    have hb : b ∈ ({x} : Set X) := hcl.symm ▸ trivial
    exact hab (ha.trans hb.symm)

/-- Every locally connected, $T_1$, nondegenerate, biconnected space is hyperconnected. -/
theorem preirreducibleSpace_of_locallyConnected_t1_nontrivial_biconnected
    [LocallyConnectedSpace X] [T1Space X] [Nontrivial X] [BiconnectedSpace X] :
    PreirreducibleSpace X := by
  refine ⟨fun U V hUo hVo hUne hVne ↦ ?_⟩
  rw [univ_inter] at hUne hVne ⊢
  by_contra hdisj
  rw [Set.not_nonempty_iff_eq_empty] at hdisj
  obtain ⟨x, hxU⟩ := hUne
  obtain ⟨y, hyV⟩ := hVne
  obtain ⟨U', ⟨hU'o, hxU', hU'c⟩, hU'sub⟩ :=
    (LocallyConnectedSpace.open_connected_basis x).mem_iff.mp (hUo.mem_nhds hxU)
  obtain ⟨V', ⟨hV'o, hyV', hV'c⟩, hV'sub⟩ :=
    (LocallyConnectedSpace.open_connected_basis y).mem_iff.mp (hVo.mem_nhds hyV)
  have hU'V'_disj : Disjoint U' V' := by
    rw [Set.disjoint_iff_inter_eq_empty]
    exact Set.eq_empty_of_subset (Set.inter_subset_inter hU'sub hV'sub) hdisj
  have hU'subVc : U' ⊆ V'ᶜ := hU'V'_disj.subset_compl_right
  let M : Set X := connectedComponentIn V'ᶜ x
  have hMconn : IsPreconnected M := isPreconnected_connectedComponentIn
  have hU'subM : U' ⊆ M := hU'c.isPreconnected.subset_connectedComponentIn hxU' hU'subVc
  have hxM : x ∈ M := hU'subM hxU'
  have hMclosed : IsClosed M := by
    rw [← closure_subset_iff_isClosed]
    exact hMconn.closure.subset_connectedComponentIn (subset_closure hxM)
      (hV'o.isClosed_compl.closure_subset_iff.mpr (connectedComponentIn_subset V'ᶜ x))
  have hMnon : ¬ M.Subsingleton := fun hsub ↦
    (infinite_of_isOpen_nonempty hU'o ⟨x, hxU'⟩) (hsub.anti hU'subM).finite
  have hV'subMc : V' ⊆ Mᶜ := fun z hzV' hzM ↦ connectedComponentIn_subset V'ᶜ x hzM hzV'
  have hMcnon : ¬ Mᶜ.Subsingleton := fun hsub ↦
    (infinite_of_isOpen_nonempty hV'o ⟨y, hyV'⟩) (hsub.anti hV'subMc).finite
  have hMcconn : IsPreconnected Mᶜ := by
    intro A B hAo hBo hcov hA hB
    by_contra hAB
    rw [Set.not_nonempty_iff_eq_empty] at hAB
    -- Since `V' ⊆ Mᶜ` is connected, `V'` lies entirely in `A` or entirely in `B`.
    have hsep : (∃ W : Set X, IsOpen W ∧ W ⊆ Mᶜ ∧ W.Nonempty ∧ Disjoint W V' ∧
        ∀ z ∈ closure W, z ∈ M ∪ W) := by
      have hdisj_case : ∀ (P Q : Set X), IsOpen P → IsOpen Q → Mᶜ ⊆ P ∪ Q →
          (Mᶜ ∩ Q).Nonempty → Mᶜ ∩ (P ∩ Q) = ∅ → V' ⊆ P →
          ∃ W : Set X, IsOpen W ∧ W ⊆ Mᶜ ∧ W.Nonempty ∧ Disjoint W V' ∧
            ∀ z ∈ closure W, z ∈ M ∪ W := by
        intro P Q hPo hQo hPQ hQne hPQempty hV'P
        refine ⟨Mᶜ ∩ Q, hMclosed.isOpen_compl.inter hQo, inter_subset_left, hQne, ?_, ?_⟩
        · rw [Set.disjoint_left]
          intro z ⟨hzMc, hzQ⟩ hzV'
          exact Set.eq_empty_iff_forall_notMem.mp hPQempty z ⟨hzMc, hV'P hzV', hzQ⟩
        · intro z hzcl
          by_cases hzM : z ∈ M
          · exact Or.inl hzM
          · right
            refine ⟨hzM, ?_⟩
            rcases hPQ hzM with hzP | hzQ
            · exfalso
              obtain ⟨w, hw, ⟨hwMc, hwQ⟩⟩ :=
                mem_closure_iff.mp hzcl (Mᶜ ∩ P) (hMclosed.isOpen_compl.inter hPo) ⟨hzM, hzP⟩
              exact Set.eq_empty_iff_forall_notMem.mp hPQempty w ⟨hwMc, hw.2, hwQ⟩
            · exact hzQ
      by_cases hV'A : (V' ∩ A).Nonempty
      · have hV'subA : V' ⊆ A := by
          intro z hzV'
          rcases hcov (hV'subMc hzV') with hzA | hzB
          · exact hzA
          · exfalso
            obtain ⟨w, hwV', hwA, hwB⟩ :=
              hV'c.isPreconnected A B hAo hBo (hV'subMc.trans hcov) hV'A ⟨z, hzV', hzB⟩
            exact Set.eq_empty_iff_forall_notMem.mp hAB w ⟨hV'subMc hwV', hwA, hwB⟩
        exact hdisj_case A B hAo hBo hcov hB hAB hV'subA
      · have hV'subB : V' ⊆ B := fun z hzV' ↦
          (hcov (hV'subMc hzV')).resolve_left fun hzA ↦ hV'A ⟨z, hzV', hzA⟩
        have hcov' : Mᶜ ⊆ B ∪ A := by simpa only [union_comm] using hcov
        have hAB' : Mᶜ ∩ (B ∩ A) = ∅ := by simpa only [inter_comm] using hAB
        exact hdisj_case B A hBo hAo hcov' hA hAB' hV'subB
    obtain ⟨W, hWo, hWsubMc, ⟨b, hbW⟩, hWdisjV', hclW⟩ := hsep
    let B₀ : Set X := connectedComponentIn W b
    have hB₀o : IsOpen B₀ := hWo.connectedComponentIn
    have hB₀conn : IsPreconnected B₀ := isPreconnected_connectedComponentIn
    have hB₀subW : B₀ ⊆ W := connectedComponentIn_subset W b
    have hbB₀ : b ∈ B₀ := mem_connectedComponentIn hbW
    have hB₀cl_sub : closure B₀ ⊆ M ∪ B₀ := by
      intro z hzcl
      rcases hclW z (closure_mono hB₀subW hzcl) with hzM | hzW
      · exact Or.inl hzM
      · right
        have hB₀z_conn : IsPreconnected (B₀ ∪ {z}) :=
          hB₀conn.subset_closure subset_union_left fun w hw ↦
            hw.elim (fun hwB₀ ↦ subset_closure hwB₀) (fun h ↦ h ▸ hzcl)
        have hB₀z_subW : B₀ ∪ {z} ⊆ W := union_subset hB₀subW (singleton_subset_iff.mpr hzW)
        exact (hB₀z_conn.subset_connectedComponentIn (Or.inl hbB₀) hB₀z_subW) (Or.inr rfl)
    have hmeetM : (closure B₀ ∩ M).Nonempty := by
      by_contra hno
      rw [Set.not_nonempty_iff_eq_empty] at hno
      have hB₀closed : IsClosed B₀ := by
        rw [← closure_subset_iff_isClosed]
        intro z hzcl
        rcases hB₀cl_sub hzcl with hzM | hzB₀
        · exact (Set.eq_empty_iff_forall_notMem.mp hno z ⟨hzcl, hzM⟩).elim
        · exact hzB₀
      have huniv : B₀ = Set.univ := IsClopen.eq_univ ⟨hB₀closed, hB₀o⟩ ⟨b, hbB₀⟩
      exact hWsubMc (hB₀subW (huniv ▸ mem_univ x)) hxM
    obtain ⟨z, hzcl, hzM⟩ := hmeetM
    have hB₀z_conn : IsPreconnected (B₀ ∪ {z}) :=
      hB₀conn.subset_closure subset_union_left fun w hw ↦
        hw.elim (fun hwB₀ ↦ subset_closure hwB₀) (fun h ↦ h ▸ hzcl)
    have hMB₀_conn : IsPreconnected (M ∪ B₀) := by
      have heq : M ∪ B₀ = M ∪ (B₀ ∪ {z}) := by
        ext w; simp only [mem_union, mem_singleton_iff]
        exact ⟨fun h ↦ h.elim Or.inl (fun h' ↦ Or.inr (Or.inl h')),
          fun h ↦ h.elim Or.inl (fun h' ↦ h'.elim Or.inr (fun hwz ↦ Or.inl (hwz ▸ hzM)))⟩
      rw [heq]
      exact hMconn.union z hzM (Or.inr rfl) hB₀z_conn
    have hMB₀_subVc : M ∪ B₀ ⊆ V'ᶜ :=
      union_subset (connectedComponentIn_subset V'ᶜ x) (hB₀subW.trans hWdisjV'.subset_compl_right)
    have hbM : b ∈ M :=
      (hMB₀_conn.subset_connectedComponentIn (Or.inl hxM) hMB₀_subVc) (Or.inr hbB₀)
    exact hWsubMc hbW hbM
  rcases BiconnectedSpace.partition_subsingleton M Mᶜ hMconn hMcconn
      disjoint_compl_right (union_compl_self M) with hMs | hMcs
  · exact hMnon hMs
  · exact hMcnon hMcs

/-- In a hyperconnected, $T_1$, nontrivial, biconnected space, no two disjoint dense subsets
can exist. -/
private theorem not_disjoint_dense_of_preirreducible_t1_nontrivial_biconnected
    [PreirreducibleSpace X] [T1Space X] [Nontrivial X] [BiconnectedSpace X]
    {A B : Set X} (hAd : Dense A) (hBd : Dense B) (hdisj : Disjoint A B) : False := by
  have hAc : IsPreconnected A := isPreconnected_of_dense_of_preirreducible hAd
  have hAcd : Dense Aᶜ := hBd.mono hdisj.subset_compl_left
  have hAcc : IsPreconnected Aᶜ := isPreconnected_of_dense_of_preirreducible hAcd
  rcases BiconnectedSpace.partition_subsingleton A Aᶜ hAc hAcc
      disjoint_compl_right (union_compl_self A) with hAs | hAcs
  · exact not_subsingleton_of_dense hAd hAs
  · exact not_subsingleton_of_dense hAcd hAcs

/-! ### Theorem A: First-countable, locally connected, $T_1$, biconnected spaces -/

/-- Every first-countable, locally connected, $T_1$, biconnected space has at most one point. -/
theorem subsingleton_of_firstCountable_locallyConnected_t1_biconnected
    [FirstCountableTopology X] [LocallyConnectedSpace X] [T1Space X] [BiconnectedSpace X] :
    Subsingleton X := by
  by_contra hnot
  let : Nontrivial X := not_subsingleton_iff_nontrivial.mp hnot
  let : PreirreducibleSpace X := preirreducibleSpace_of_locallyConnected_t1_nontrivial_biconnected
  -- Choose a nonempty open set `U₀` achieving the minimum cardinality `κ` (dispersion character).
  let P := {U : Set X // IsOpen U ∧ U.Nonempty}
  let S : Set Cardinal.{u} := Set.range (fun U : P ↦ #U.val)
  have hSne : S.Nonempty := ⟨#(Set.univ : Set X),
    ⟨Set.univ, isOpen_univ, Set.univ_nonempty⟩, rfl⟩
  let κ : Cardinal.{u} := sInf S
  have hκ_mem : κ ∈ S := csInf_mem hSne
  obtain ⟨U₀, hU₀_card⟩ := hκ_mem
  dsimp only at hU₀_card
  have hκ_le : ∀ U : Set X, IsOpen U → U.Nonempty → κ ≤ #U := fun U hUo hUne ↦
    csInf_le (OrderBot.bddBelow S) ⟨⟨U, hUo, hUne⟩, rfl⟩
  have hU₀_inf : U₀.val.Infinite := infinite_of_isOpen_nonempty U₀.property.1 U₀.property.2
  have hκ_ge : ℵ₀ ≤ κ := by
    rw [← hU₀_card]
    have : Infinite U₀.val := hU₀_inf.to_subtype
    exact Cardinal.aleph0_le_mk U₀.val
  -- Build a basis of nonempty open subsets of `U₀` indexed by `U₀ × ℕ`.
  have hbasis : ∀ x : U₀.val, ∃ s : ℕ → Set X,
      (∀ n, IsOpen (s n) ∧ x.val ∈ s n ∧ s n ⊆ U₀.val) ∧
      (∀ W : Set X, IsOpen W → x.val ∈ W → ∃ n, s n ⊆ W) := fun x ↦ by
    obtain ⟨t, ht⟩ := (𝓝 x.val).exists_antitone_basis
    have hopen : ∀ n, ∃ B : Set X, IsOpen B ∧ x.val ∈ B ∧ B ⊆ t n ∩ U₀.val := fun n ↦ by
      obtain ⟨B, hBsub, hBo, hxB⟩ := mem_nhds_iff.mp
        (Filter.inter_mem (ht.mem n) (U₀.property.1.mem_nhds x.property))
      exact ⟨B, hBo, hxB, hBsub⟩
    refine ⟨fun n ↦ (hopen n).choose,
      fun n ↦ ⟨(hopen n).choose_spec.1, (hopen n).choose_spec.2.1,
        (hopen n).choose_spec.2.2.trans inter_subset_right⟩,
      fun W hWo hxW ↦ ?_⟩
    obtain ⟨n, hn⟩ := ht.mem_iff.mp (hWo.mem_nhds hxW)
    exact ⟨n, (hopen n).choose_spec.2.2.trans (inter_subset_left.trans hn)⟩
  let I : Type u := U₀.val × ULift.{u} ℕ
  let V : I → Set X := fun ⟨x, n⟩ ↦ (hbasis x).choose n.down
  have hV_open : ∀ i, IsOpen (V i) := fun ⟨x, n⟩ ↦ ((hbasis x).choose_spec.1 n.down).1
  have hV_ne : ∀ i, (V i).Nonempty := fun ⟨x, n⟩ ↦ ⟨x.val, ((hbasis x).choose_spec.1 n.down).2.1⟩
  have hI_card : #I = κ := by
    change #(U₀.val × ULift.{u} ℕ) = κ
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, hU₀_card, Cardinal.mk_uLift,
      Cardinal.mk_nat, Cardinal.lift_aleph0]
    exact Cardinal.mul_eq_left hκ_ge hκ_ge Cardinal.aleph0_ne_zero
  -- Index `V` along `κ.ord.ToType`, a well-order of order type `κ.ord`.
  have hα_card : #(κ.ord.ToType) = κ := by
    rw [← Ordinal.card_type (· < · : κ.ord.ToType → κ.ord.ToType → Prop),
      Ordinal.type_toType, Cardinal.card_ord]
  let e : κ.ord.ToType ≃ I := (Cardinal.eq.mp (hα_card.trans hI_card.symm)).some
  let W : κ.ord.ToType → Set X := fun i ↦ V (e i)
  have hW_card : ∀ i, κ ≤ #(W i) := fun i ↦ hκ_le (W i) (hV_open (e i)) (hV_ne (e i))
  have hinit_lt : ∀ i : κ.ord.ToType, #{y : κ.ord.ToType // y < i} < κ := fun i ↦ by
    have hlt : Ordinal.typein (· < · : κ.ord.ToType → κ.ord.ToType → Prop) i < κ.ord := by
      simpa only [Ordinal.type_toType] using
        Ordinal.typein_lt_type (· < · : κ.ord.ToType → κ.ord.ToType → Prop) i
    have hcard : (Ordinal.typein (· < · : κ.ord.ToType → κ.ord.ToType → Prop) i).card < κ :=
      Cardinal.lt_ord.mp hlt
    simpa [Ordinal.card_typein] using hcard
  -- Transfinite recursion along `κ.ord.ToType` picking disjoint fresh pairs `(a_i, b_i) ∈ W i`.
  have hstep : ∀ (i : κ.ord.ToType) (old : ∀ j, j < i → X × X),
      ∃ p : X × X, p.1 ∈ W i ∧ p.2 ∈ W i ∧ p.1 ≠ p.2 ∧
        ∀ j (hj : j < i), p.1 ≠ (old j hj).1 ∧ p.1 ≠ (old j hj).2 ∧
          p.2 ≠ (old j hj).1 ∧ p.2 ≠ (old j hj).2 := by
    intro i old
    let pred := {y : κ.ord.ToType // y < i}
    let used : Set X :=
      range (fun j : pred ↦ (old j.val j.property).1) ∪
        range (fun j : pred ↦ (old j.val j.property).2)
    have hused_lt : #used < κ := by
      have h1 : #(range (fun j : pred ↦ (old j.val j.property).1)) ≤ #pred :=
        Cardinal.mk_range_le
      have h2 : #(range (fun j : pred ↦ (old j.val j.property).2)) ≤ #pred :=
        Cardinal.mk_range_le
      calc #used ≤ #(range (fun j : pred ↦ (old j.val j.property).1)) +
              #(range (fun j : pred ↦ (old j.val j.property).2)) := Cardinal.mk_union_le _ _
        _ ≤ #pred + #pred := add_le_add h1 h2
        _ < κ := Cardinal.add_lt_of_lt hκ_ge (hinit_lt i) (hinit_lt i)
    have hrem : ¬ ((W i \ used : Set X)).Subsingleton := by
      intro hsub
      have hsub_le : #((W i \ used : Set X)) ≤ 1 :=
        Cardinal.mk_le_one_iff_set_subsingleton.mpr hsub
      have hWi_le : #(W i) ≤ #((W i \ used : Set X)) + #used := by
        calc #(W i) ≤ #((W i \ used ∪ used : Set X)) :=
              Cardinal.mk_le_mk_of_subset (by intro z hz; by_cases h : z ∈ used <;> simp [hz, h])
          _ ≤ #((W i \ used : Set X)) + #used := Cardinal.mk_union_le _ _
      have hlt : #((W i \ used : Set X)) + #used < κ :=
        Cardinal.add_lt_of_lt hκ_ge
          (hsub_le.trans_lt (Cardinal.one_lt_aleph0.trans_le hκ_ge)) hused_lt
      exact hlt.not_ge ((hW_card i).trans hWi_le)
    obtain ⟨a, ⟨haW, haU⟩, b, ⟨hbW, hbU⟩, hab⟩ := Set.not_subsingleton_iff.mp hrem
    refine ⟨(a, b), haW, hbW, hab, fun j hj ↦ ?_⟩
    exact ⟨fun h ↦ haU (Or.inl ⟨⟨j, hj⟩, h.symm⟩), fun h ↦ haU (Or.inr ⟨⟨j, hj⟩, h.symm⟩),
      fun h ↦ hbU (Or.inl ⟨⟨j, hj⟩, h.symm⟩), fun h ↦ hbU (Or.inr ⟨⟨j, hj⟩, h.symm⟩)⟩
  let f : κ.ord.ToType → X × X := wellFounded_lt.fix fun i old ↦ (hstep i old).choose
  have hf_spec : ∀ i : κ.ord.ToType,
      (f i).1 ∈ W i ∧ (f i).2 ∈ W i ∧ (f i).1 ≠ (f i).2 ∧
        ∀ j, j < i → (f i).1 ≠ (f j).1 ∧ (f i).1 ≠ (f j).2 ∧
          (f i).2 ≠ (f j).1 ∧ (f i).2 ≠ (f j).2 := fun i ↦ by
    dsimp only [f]
    rw [WellFounded.fix_eq]
    exact (hstep i (fun j _ ↦ f j)).choose_spec
  let A : Set X := range (fun i ↦ (f i).1)
  let B : Set X := range (fun i ↦ (f i).2)
  have hAB_disj : Disjoint A B := by
    rw [Set.disjoint_left]
    rintro _ ⟨i, rfl⟩ ⟨j, hij⟩
    rcases lt_trichotomy i j with hlt | rfl | hgt
    · exact ((hf_spec j).2.2.2 i hlt).2.2.1 hij
    · exact (hf_spec i).2.2.1 hij.symm
    · exact ((hf_spec i).2.2.2 j hgt).2.1 hij.symm
  have hA_dense : Dense A := by
    rw [dense_iff_inter_open]
    intro O hOo hOne
    have hOU : (O ∩ U₀.val).Nonempty := by
      have h := PreirreducibleSpace.isPreirreducible_univ O U₀.val hOo U₀.property.1
        (by simpa only [univ_inter] using hOne)
        (by simpa only [univ_inter] using U₀.property.2)
      simpa only [univ_inter] using h
    obtain ⟨x, hxO, hxU₀⟩ := hOU
    obtain ⟨n, hn⟩ := (hbasis ⟨x, hxU₀⟩).choose_spec.2 O hOo hxO
    let i : κ.ord.ToType := e.symm (⟨x, hxU₀⟩, ULift.up n)
    have hWi : W i = (hbasis ⟨x, hxU₀⟩).choose n := by
      simp only [W, i, Equiv.apply_symm_apply, V]
    exact ⟨(f i).1, hn (hWi ▸ (hf_spec i).1), i, rfl⟩
  have hB_dense : Dense B := by
    rw [dense_iff_inter_open]
    intro O hOo hOne
    have hOU : (O ∩ U₀.val).Nonempty := by
      have h := PreirreducibleSpace.isPreirreducible_univ O U₀.val hOo U₀.property.1
        (by simpa only [univ_inter] using hOne)
        (by simpa only [univ_inter] using U₀.property.2)
      simpa only [univ_inter] using h
    obtain ⟨x, hxO, hxU₀⟩ := hOU
    obtain ⟨n, hn⟩ := (hbasis ⟨x, hxU₀⟩).choose_spec.2 O hOo hxO
    let i : κ.ord.ToType := e.symm (⟨x, hxU₀⟩, ULift.up n)
    have hWi : W i = (hbasis ⟨x, hxU₀⟩).choose n := by
      simp only [W, i, Equiv.apply_symm_apply, V]
    exact ⟨(f i).2, hn (hWi ▸ (hf_spec i).2.1), i, rfl⟩
  exact not_disjoint_dense_of_preirreducible_t1_nontrivial_biconnected hA_dense hB_dense hAB_disj

/-! ### Theorems D, E, F: Separable, locally connected, $T_1$, nondegenerate, biconnected spaces -/

/-- Every separable, locally connected, $T_1$, nondegenerate, biconnected space has a countable
nonempty open subset. -/
private theorem exists_countable_open_nonempty_of_separable_locallyConnected_t1_biconnected
    [SeparableSpace X] [LocallyConnectedSpace X] [T1Space X] [Nontrivial X] [BiconnectedSpace X] :
    ∃ U : Set X, IsOpen U ∧ U.Nonempty ∧ U.Countable := by
  let : PreirreducibleSpace X := preirreducibleSpace_of_locallyConnected_t1_nontrivial_biconnected
  obtain ⟨D, hD_cnt, hD_dense⟩ := exists_countable_dense X
  have hDc_not_dense : ¬ Dense Dᶜ := fun hDc ↦
    not_disjoint_dense_of_preirreducible_t1_nontrivial_biconnected hD_dense hDc
      disjoint_compl_right
  rw [dense_iff_closure_eq] at hDc_not_dense
  have hU_ne : (closure Dᶜ)ᶜ.Nonempty := by
    by_contra hemp
    rw [Set.not_nonempty_iff_eq_empty, Set.compl_empty_iff] at hemp
    exact hDc_not_dense hemp
  have hU_sub : (closure Dᶜ)ᶜ ⊆ D := fun x hx ↦ by
    by_contra hxD
    exact hx (subset_closure hxD)
  exact ⟨(closure Dᶜ)ᶜ, isClosed_closure.isOpen_compl, hU_ne, hD_cnt.mono hU_sub⟩

/-- Every separable, locally connected, $T_1$, nondegenerate, biconnected space has a countable
dispersion set. -/
theorem hasCountableDispersionSet_of_separable_locallyConnected_t1_biconnected
    [SeparableSpace X] [LocallyConnectedSpace X] [T1Space X] [Nontrivial X] [BiconnectedSpace X] :
    HasCountableDispersionSet X := by
  let : PreirreducibleSpace X := preirreducibleSpace_of_locallyConnected_t1_nontrivial_biconnected
  obtain ⟨D, hD_cnt, hD_dense⟩ := exists_countable_dense X
  have hD_conn : IsPreconnected D := isPreconnected_of_dense_of_preirreducible hD_dense
  have hD_non : ¬ D.Subsingleton := not_subsingleton_of_dense hD_dense
  refine ⟨D, hD_cnt, fun C hCsub hCconn ↦ ?_⟩
  have hDsubCc : D ⊆ Cᶜ := fun x hxD hxC ↦ hCsub hxC hxD
  have hCc_dense : Dense Cᶜ := hD_dense.mono hDsubCc
  have hCc_conn : IsPreconnected Cᶜ := isPreconnected_of_dense_of_preirreducible hCc_dense
  have hCc_non : ¬ Cᶜ.Subsingleton := not_subsingleton_of_dense hCc_dense
  exact (BiconnectedSpace.partition_subsingleton Cᶜ C hCc_conn hCconn disjoint_compl_left
    (compl_union_self C)).resolve_left hCc_non

/-- Every separable, locally connected, $T_1$, nondegenerate, biconnected space is not Baire. -/
theorem not_baireSpace_of_separable_locallyConnected_t1_biconnected
    [SeparableSpace X] [LocallyConnectedSpace X] [T1Space X] [Nontrivial X] [BiconnectedSpace X] :
    ¬ BaireSpace X := by
  intro hbaire
  obtain ⟨U, hUo, hUne, hUcnt⟩ :=
    exists_countable_open_nonempty_of_separable_locallyConnected_t1_biconnected (X := X)
  have : Countable U := hUcnt.to_subtype
  have hopen : ∀ u : U, IsOpen ({u.val}ᶜ : Set X) := fun _ ↦ isClosed_singleton.isOpen_compl
  have hdense : ∀ u : U, Dense ({u.val}ᶜ : Set X) := fun u ↦ by
    rw [dense_iff_inter_open]
    intro V hVo hVne
    have hVinf : V.Infinite := infinite_of_isOpen_nonempty hVo hVne
    obtain ⟨v, hvV, hvu⟩ := (hVinf.sdiff (Set.finite_singleton u.val)).nonempty
    exact ⟨v, hvV, hvu⟩
  have hd : Dense (⋂ u : U, ({u.val}ᶜ : Set X)) :=
    dense_iInter_of_isOpen hopen hdense
  obtain ⟨x, hxU, hxI⟩ := dense_iff_inter_open.mp hd U hUo hUne
  exact (mem_iInter.mp hxI ⟨x, hxU⟩) rfl

/-- Every separable, locally connected, Lindelöf, homogeneous, $T_1$, nondegenerate, biconnected
space is countable. -/
private theorem countable_of_separable_locallyConnected_lindelof_homogeneous_t1_biconnected
    [SeparableSpace X] [LocallyConnectedSpace X] [LindelofSpace X] [HomogeneousSpace X]
    [T1Space X] [Nontrivial X] [BiconnectedSpace X] : Countable X := by
  obtain ⟨U, hUo, ⟨u₀, hu₀⟩, hUcnt⟩ :=
    exists_countable_open_nonempty_of_separable_locallyConnected_t1_biconnected (X := X)
  choose h hh using fun x : X ↦ HomogeneousSpace.out u₀ x
  let V : X → Set X := fun x ↦ h x '' U
  have hVo : ∀ x, IsOpen (V x) := fun x ↦ (h x).isOpenMap U hUo
  have hVcov : Set.univ ⊆ ⋃ x, V x := fun x _ ↦
    mem_iUnion.mpr ⟨x, u₀, hu₀, hh x⟩
  obtain ⟨t, ht_cnt, ht_cov⟩ :=
    isLindelof_iff_countable_subcover.mp (isLindelof_univ (X := X)) V hVo hVcov
  have huniv_cnt : (Set.univ : Set X).Countable :=
    (ht_cnt.biUnion fun x _ ↦ hUcnt.image (h x)).mono ht_cov
  exact Set.countable_univ_iff.mp huniv_cnt

/-- Every separable, locally connected, Lindelöf, homogeneous, $T_1$, nondegenerate, biconnected
space is $\sigma$-compact. -/
theorem sigmaCompactSpace_of_separable_locallyConnected_lindelof_homogeneous_t1_biconnected
    [SeparableSpace X] [LocallyConnectedSpace X] [LindelofSpace X] [HomogeneousSpace X]
    [T1Space X] [Nontrivial X] [BiconnectedSpace X] : SigmaCompactSpace X := by
  have : Countable X :=
    countable_of_separable_locallyConnected_lindelof_homogeneous_t1_biconnected
  obtain ⟨f, hf⟩ := exists_surjective_nat X
  refine ⟨⟨fun n ↦ {f n}, fun _ ↦ isCompact_singleton, ?_⟩⟩
  ext x
  simp only [mem_iUnion, mem_singleton_iff, mem_univ, iff_true]
  obtain ⟨n, rfl⟩ := hf x
  exact ⟨n, rfl⟩

/-- Every separable, locally connected, Lindelöf, homogeneous, $T_1$, nondegenerate, biconnected
space is not countable dense homogeneous. -/
theorem not_cdh_of_separable_locallyConnected_lindelof_homogeneous_t1_biconnected
    [SeparableSpace X] [LocallyConnectedSpace X] [LindelofSpace X] [HomogeneousSpace X]
    [T1Space X] [Nontrivial X] [BiconnectedSpace X] : ¬ CountableDenseHomogeneousSpace X := by
  intro hcdh
  have : Countable X :=
    countable_of_separable_locallyConnected_lindelof_homogeneous_t1_biconnected
  obtain ⟨x₀, _, _⟩ := exists_pair_ne X
  have hd_compl : Dense ({x₀}ᶜ : Set X) := by
    rw [dense_iff_inter_open]
    intro V hVo hVne
    obtain ⟨v, hvV, hvne⟩ :=
      ((infinite_of_isOpen_nonempty hVo hVne).sdiff (Set.finite_singleton x₀)).nonempty
    exact ⟨v, hvV, hvne⟩
  obtain ⟨e, he⟩ := CountableDenseHomogeneousSpace.out Set.univ ({x₀}ᶜ : Set X)
    (Set.to_countable _) dense_univ (Set.to_countable _) hd_compl
  have : x₀ ∈ ({x₀}ᶜ : Set X) := by
    rw [← he]
    exact ⟨e.symm x₀, trivial, e.apply_symm_apply x₀⟩
  exact this rfl

end LocallyConnectedCore

end TopologyByExample
