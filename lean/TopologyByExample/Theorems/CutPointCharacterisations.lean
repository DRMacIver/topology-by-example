/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Zorn
public import TopologyByExample.Theorems.ExistingCharacterisations
public import TopologyByExample.Theorems.OneManifoldClassification

/-!
# Cut-point characterisations of `[0, 1]` and `Circle` (Moore's theorems)

Proves:
1. Whyburn's non-cut-point theorem for compact connected Hausdorff spaces: in any separation
   `X \ {p} = U ⊔ V`, each side contains a non-cut point of `X`; in particular every nontrivial
   compact connected Hausdorff space has at least two non-cut points.
2. **Moore's arc characterisation:** every compact connected Hausdorff space with at most two
   non-cut points is linearly orderable; if it is also separable and nontrivial, it is homeomorphic
   to `unitInterval`.
3. **Moore's circle characterisation:** every nontrivial compact connected separable Hausdorff
   space disconnected by every pair of distinct points is homeomorphic to `Circle`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

universe u

namespace TopologyByExample.Characterisations

/-! ### Separations and Whyburn's non-cut-point theorem -/

section NonCutPoints

/-- Pulling back preconnectedness along `Subtype.val`. -/
private lemma isPreconnected_of_image_subtypeVal {X : Type u} [TopologicalSpace X] {A : Set X}
    {S : Set A} (h : IsPreconnected (Subtype.val '' S)) : IsPreconnected S := by
  intro O₁ O₂ hO₁o hO₂o hcov ⟨x₁, hx₁S, hx₁O₁⟩ ⟨x₂, hx₂S, hx₂O₂⟩
  rw [isOpen_induced_iff] at hO₁o hO₂o
  obtain ⟨W₁, hW₁o, rfl⟩ := hO₁o
  obtain ⟨W₂, hW₂o, rfl⟩ := hO₂o
  have hcov' : Subtype.val '' S ⊆ W₁ ∪ W₂ := by
    rintro _ ⟨x, hxS, rfl⟩
    exact hcov hxS
  obtain ⟨_, ⟨x, hxS, rfl⟩, hxW₁, hxW₂⟩ :=
    h W₁ W₂ hW₁o hW₂o hcov' ⟨x₁.val, ⟨x₁, hx₁S, rfl⟩, hx₁O₁⟩ ⟨x₂.val, ⟨x₂, hx₂S, rfl⟩, hx₂O₂⟩
  exact ⟨x, hxS, hxW₁, hxW₂⟩

/-- A non-preconnected complement `Sᶜ` of a closed set `S` splits into two disjoint nonempty open
sets of `X`. -/
private lemma exists_separation_of_not_isPreconnected {X : Type u} [TopologicalSpace X]
    {S : Set X} (hScl : IsClosed S) (hnot : ¬IsPreconnected Sᶜ) :
    ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ U.Nonempty ∧ V.Nonempty ∧
      Disjoint U V ∧ U ∪ V = Sᶜ := by
  rw [IsPreconnected] at hnot
  push Not at hnot
  obtain ⟨A, B, hAo, hBo, hcov, hAne, hBne, hdisj⟩ := hnot
  have hSc : IsOpen Sᶜ := hScl.isOpen_compl
  refine ⟨Sᶜ ∩ A, Sᶜ ∩ B, hSc.inter hAo, hSc.inter hBo, hAne, hBne, ?_, ?_⟩
  · rw [Set.disjoint_left]
    intro x ⟨hxS, hxA⟩ ⟨_, hxB⟩
    exact Set.eq_empty_iff_forall_notMem.1 hdisj x ⟨hxS, hxA, hxB⟩
  · ext x
    constructor
    · rintro (⟨hxS, _⟩ | ⟨hxS, _⟩) <;> exact hxS
    · intro hxS
      rcases hcov hxS with hxA | hxB
      · exact Or.inl ⟨hxS, hxA⟩
      · exact Or.inr ⟨hxS, hxB⟩

/-- In a connected space, if `U` and `V` are disjoint open sets partitioning `{p}ᶜ`, then
`U ∪ {p}` is closed and connected. -/
private lemma isClosed_and_isPreconnected_side {X : Type u} [TopologicalSpace X]
    [PreconnectedSpace X] {p : X} {U V : Set X} (hUo : IsOpen U) (hVo : IsOpen V)
    (hdisj : Disjoint U V) (hpart : U ∪ V = ({p} : Set X)ᶜ) :
    IsClosed (U ∪ {p}) ∧ IsPreconnected (U ∪ {p}) := by
  have hpU : p ∉ U := fun h ↦ by
    have : p ∈ U ∪ V := Or.inl h; rw [hpart] at this; exact this rfl
  have hpV : p ∉ V := fun h ↦ by
    have : p ∈ U ∪ V := Or.inr h; rw [hpart] at this; exact this rfl
  have hcompl : (U ∪ {p})ᶜ = V := by
    ext x
    constructor
    · intro hx
      have hxp : x ∈ ({p} : Set X)ᶜ := fun h ↦ hx (Or.inr h)
      rw [← hpart] at hxp
      exact hxp.resolve_left fun hU ↦ hx (Or.inl hU)
    · rintro hxV (hxU | hxp)
      · exact Set.disjoint_left.1 hdisj hxU hxV
      · exact hpV (hxp ▸ hxV)
  have hcl : IsClosed (U ∪ {p}) := isOpen_compl_iff.1 (hcompl ▸ hVo)
  refine ⟨hcl, ?_⟩
  intro A B hAo hBo hcov ⟨a, haUp, haA⟩ ⟨b, hbUp, hbB⟩
  by_contra hAB
  rw [not_nonempty_iff_eq_empty] at hAB
  have hdisjAB : ∀ x ∈ U ∪ {p}, ¬(x ∈ A ∧ x ∈ B) := fun x hx h ↦
    Set.eq_empty_iff_forall_notMem.1 hAB x ⟨hx, h⟩
  have hcase : ∀ (A' B' : Set X), IsOpen A' → IsOpen B' → U ∪ {p} ⊆ A' ∪ B' →
      (∀ x ∈ U ∪ {p}, ¬(x ∈ A' ∧ x ∈ B')) → p ∈ A' → ((U ∪ {p}) ∩ B').Nonempty → False := by
    intro A' B' hA'o hB'o hcov' hdisj' hpA' ⟨y, hyUp, hyB'⟩
    have hyU : y ∈ U := hyUp.resolve_right fun hyp ↦ hdisj' p (Or.inr rfl) ⟨hpA', hyp ▸ hyB'⟩
    have hcovX : (univ : Set X) ⊆ (A' ∪ V) ∪ (B' ∩ U) := fun x _ ↦ by
      by_cases hxV : x ∈ V
      · exact Or.inl (Or.inr hxV)
      · have hxUp : x ∈ U ∪ {p} := by
          by_contra hxnot
          have : x ∈ (U ∪ {p})ᶜ := hxnot
          rw [hcompl] at this
          exact hxV this
        rcases hcov' hxUp with hxA' | hxB'
        · exact Or.inl (Or.inl hxA')
        · have hxU : x ∈ U :=
            hxUp.resolve_right fun hxp ↦ hdisj' p (Or.inr rfl) ⟨hpA', hxp ▸ hxB'⟩
          exact Or.inr ⟨hxB', hxU⟩
    obtain ⟨z, _, hz1, hz2⟩ := isPreconnected_univ (A' ∪ V) (B' ∩ U) (hA'o.union hVo)
      (hB'o.inter hUo) hcovX ⟨p, mem_univ _, Or.inl hpA'⟩ ⟨y, mem_univ _, hyB', hyU⟩
    rcases hz1 with hzA' | hzV
    · exact hdisj' z (Or.inl hz2.2) ⟨hzA', hz2.1⟩
    · exact Set.disjoint_left.1 hdisj hz2.2 hzV
  rcases hcov (Or.inr rfl) with hpA | hpB
  · exact hcase A B hAo hBo hcov hdisjAB hpA ⟨b, hbUp, hbB⟩
  · exact hcase B A hBo hAo (union_comm A B ▸ hcov) (fun x hx ⟨h1, h2⟩ ↦ hdisjAB x hx ⟨h2, h1⟩)
      hpB ⟨a, haUp, haA⟩

/-- A separation side strictly inside `U`: a cut point `pt ∈ U` and an open side `side ⊆ U`
separated from `p` by `pt`. -/
private structure SideIn {X : Type u} [TopologicalSpace X] (U : Set X) (p : X) where
  pt : X
  side : Set X
  pt_mem : pt ∈ U
  open_side : IsOpen side
  ne_side : side.Nonempty
  side_sub : side ⊆ U
  pt_not_mem : pt ∉ side
  open_other : IsOpen (side ∪ {pt})ᶜ
  p_mem_other : p ∈ (side ∪ {pt})ᶜ

/-- Nesting lemma for `SideIn`: if `s₂.pt ∈ s₁.side`, then `s₂.side ∪ {s₂.pt} ⊆ s₁.side`. -/
private lemma sideIn_nest {X : Type u} [TopologicalSpace X] [PreconnectedSpace X]
    {U : Set X} {p : X} (s₁ s₂ : SideIn U p) (hmem : s₂.pt ∈ s₁.side) :
    s₂.side ∪ {s₂.pt} ⊆ s₁.side := by
  have hpart₁ : s₁.side ∪ (s₁.side ∪ {s₁.pt})ᶜ = ({s₁.pt} : Set X)ᶜ := by
    ext x
    by_cases hx : x ∈ s₁.side <;> by_cases hxp : x = s₁.pt <;> simp [hx, hxp, s₁.pt_not_mem]
  have hdisj₁ : Disjoint s₁.side (s₁.side ∪ {s₁.pt})ᶜ :=
    Set.disjoint_left.2 fun _ hx hnot ↦ hnot (Or.inl hx)
  have hother_conn : IsPreconnected ((s₁.side ∪ {s₁.pt})ᶜ ∪ {s₁.pt}) :=
    (isClosed_and_isPreconnected_side s₁.open_other s₁.open_side hdisj₁.symm
      (union_comm _ _ ▸ hpart₁)).2
  have hpart₂ : s₂.side ∪ (s₂.side ∪ {s₂.pt})ᶜ = ({s₂.pt} : Set X)ᶜ := by
    ext x
    by_cases hx : x ∈ s₂.side <;> by_cases hxp : x = s₂.pt <;> simp [hx, hxp, s₂.pt_not_mem]
  have hdisj₂ : Disjoint s₂.side (s₂.side ∪ {s₂.pt})ᶜ :=
    Set.disjoint_left.2 fun _ hx hnot ↦ hnot (Or.inl hx)
  have hsub : (s₁.side ∪ {s₁.pt})ᶜ ∪ {s₁.pt} ⊆ s₂.side ∪ (s₂.side ∪ {s₂.pt})ᶜ := by
    rw [hpart₂]
    rintro w (hw | hw1) hweq
    · exact hw (Or.inl (hweq ▸ hmem))
    · exact s₁.pt_not_mem (hw1 ▸ hweq ▸ hmem)
  have hother_sub : (s₁.side ∪ {s₁.pt})ᶜ ∪ {s₁.pt} ⊆ (s₂.side ∪ {s₂.pt})ᶜ := by
    by_contra hnot
    rw [not_subset] at hnot
    obtain ⟨w, hw1, hw2⟩ := hnot
    have hwS : w ∈ s₂.side := (hsub hw1).resolve_right hw2
    obtain ⟨q, _, hqS, hqO⟩ := hother_conn s₂.side (s₂.side ∪ {s₂.pt})ᶜ s₂.open_side
      s₂.open_other hsub ⟨w, hw1, hwS⟩ ⟨p, Or.inl s₁.p_mem_other, s₂.p_mem_other⟩
    exact Set.disjoint_left.1 hdisj₂ hqS hqO
  intro w hw
  by_contra hw1
  have hw_other : w ∈ (s₁.side ∪ {s₁.pt})ᶜ ∪ {s₁.pt} := by
    by_cases hwp : w = s₁.pt
    · exact Or.inr hwp
    · exact Or.inl fun h ↦ h.elim hw1 hwp
  exact hother_sub hw_other hw

/-- Constructing a `SideIn U p` from any cut point `z ∈ U`. -/
private lemma exists_sideIn {X : Type u} [TopologicalSpace X] [PreconnectedSpace X]
    [T1Space X] {p : X} {U V : Set X} (hUo : IsOpen U) (hVo : IsOpen V)
    (hdisj : Disjoint U V) (hpart : U ∪ V = ({p} : Set X)ᶜ)
    {z : X} (hzU : z ∈ U) (hcut : ¬IsPreconnected (({z} : Set X)ᶜ)) :
    ∃ s : SideIn U p, s.pt = z := by
  have hpU : p ∉ U := fun h ↦ by
    have : p ∈ U ∪ V := Or.inl h; rw [hpart] at this; exact this rfl
  have hVp : IsPreconnected (V ∪ {p}) :=
    (isClosed_and_isPreconnected_side hVo hUo hdisj.symm (union_comm U V ▸ hpart)).2
  obtain ⟨A, B, hAo, hBo, hAne, hBne, hABd, hABp⟩ :=
    exists_separation_of_not_isPreconnected isClosed_singleton hcut
  have hVp_sub : V ∪ {p} ⊆ A ∪ B := by
    rw [hABp]
    rintro w (hwV | hwp) hzw
    · exact Set.disjoint_left.1 hdisj (hzw ▸ hzU) hwV
    · exact hpU (hwp ▸ hzw ▸ hzU)
  have hbuild : ∀ (A' B' : Set X), IsOpen A' → IsOpen B' → A'.Nonempty →
      Disjoint A' B' → A' ∪ B' = ({z} : Set X)ᶜ → V ∪ {p} ⊆ B' → ∃ s : SideIn U p, s.pt = z := by
    intro A' B' hA'o hB'o hA'ne hA'B'd hA'B'p hVpB'
    have hA'U : A' ⊆ U := fun w hw ↦ by
      have hwp : w ∈ ({p} : Set X)ᶜ := fun h ↦ Set.disjoint_left.1 hA'B'd hw (hVpB' (Or.inr h))
      rw [← hpart] at hwp
      exact hwp.resolve_right fun hwV ↦ Set.disjoint_left.1 hA'B'd hw (hVpB' (Or.inl hwV))
    have hzA' : z ∉ A' := fun h ↦ by
      have : z ∈ A' ∪ B' := Or.inl h; rw [hA'B'p] at this; exact this rfl
    have hzB' : z ∉ B' := fun h ↦ by
      have : z ∈ A' ∪ B' := Or.inr h; rw [hA'B'p] at this; exact this rfl
    have hcompl : (A' ∪ {z})ᶜ = B' := by
      ext w; constructor
      · intro hw
        have hwz : w ∈ ({z} : Set X)ᶜ := fun h ↦ hw (Or.inr h)
        rw [← hA'B'p] at hwz
        exact hwz.resolve_left fun h ↦ hw (Or.inl h)
      · rintro hwB (hwA | hwz)
        · exact Set.disjoint_left.1 hA'B'd hwA hwB
        · exact hzB' (hwz ▸ hwB)
    exact ⟨⟨z, A', hzU, hA'o, hA'ne, hA'U, hzA', hcompl ▸ hB'o, hcompl ▸ hVpB' (Or.inr rfl)⟩, rfl⟩
  by_cases hpA : p ∈ A
  · have hVpA : V ∪ {p} ⊆ A := by
      by_contra hnot; rw [not_subset] at hnot
      obtain ⟨w, hwVp, hwA⟩ := hnot
      have hwB : w ∈ B := (hVp_sub hwVp).resolve_left hwA
      obtain ⟨q, _, hqA, hqB⟩ := hVp A B hAo hBo hVp_sub ⟨p, Or.inr rfl, hpA⟩ ⟨w, hwVp, hwB⟩
      exact Set.disjoint_left.1 hABd hqA hqB
    exact hbuild B A hBo hAo hBne hABd.symm (union_comm A B ▸ hABp) hVpA
  · have hpB : p ∈ B := (hVp_sub (Or.inr rfl)).resolve_left hpA
    have hVpB : V ∪ {p} ⊆ B := by
      by_contra hnot; rw [not_subset] at hnot
      obtain ⟨w, hwVp, hwB⟩ := hnot
      have hwA : w ∈ A := (hVp_sub hwVp).resolve_right hwB
      obtain ⟨q, _, hqA, hqB⟩ := hVp A B hAo hBo hVp_sub ⟨w, hwVp, hwA⟩ ⟨p, Or.inr rfl, hpB⟩
      exact Set.disjoint_left.1 hABd hqA hqB
    exact hbuild A B hAo hBo hAne hABd hABp hVpB

/-- **Whyburn's non-cut-point lemma (side form):** in a compact connected Hausdorff space, if
`X \ {p} = U ⊔ V` is a separation, then `U` contains a non-cut point of `X`. -/
private lemma exists_nonCutPoint_in_side {X : Type u} [TopologicalSpace X] [CompactSpace X]
    [PreconnectedSpace X] [T2Space X] {p : X} {U V : Set X} (hUo : IsOpen U) (hVo : IsOpen V)
    (hUne : U.Nonempty) (hdisj : Disjoint U V) (hpart : U ∪ V = ({p} : Set X)ᶜ) :
    ∃ a ∈ U, IsPreconnected (({a} : Set X)ᶜ) := by
  classical
  by_contra hno
  push Not at hno
  choose mk hmk_pt using fun z hz ↦ exists_sideIn hUo hVo hdisj hpart hz (hno z hz)
  let r : SideIn U p → SideIn U p → Prop := fun s₁ s₂ ↦ s₁ = s₂ ∨ s₂.pt ∈ s₁.side
  have hr_trans : ∀ a b c, r a b → r b c → r a c := by
    intro a b c hab hbc
    rcases hab with rfl | hab'
    · exact hbc
    · rcases hbc with rfl | hbc'
      · exact Or.inr hab'
      · exact Or.inr (sideIn_nest a b hab' (Or.inl hbc'))
  obtain ⟨u₀, hu₀⟩ := hUne
  have hchain_ub : ∀ c : Set (SideIn U p), IsChain r c → ∃ ub, ∀ s ∈ c, r s ub := by
    intro c hc
    by_cases hce : c = ∅
    · exact ⟨mk u₀ hu₀, by simp [hce]⟩
    by_cases hmax : ∃ m ∈ c, ∀ s ∈ c, r s m
    · obtain ⟨m, _, hm⟩ := hmax; exact ⟨m, hm⟩
    push Not at hmax
    have hno_top : ∀ s ∈ c, ∃ t ∈ c, t.pt ∈ s.side := fun s hs ↦ by
      obtain ⟨t, ht, hnot⟩ := hmax s hs
      have hne : s ≠ t := fun h ↦ hnot (h ▸ Or.inl rfl)
      rcases hc hs ht hne with hst | hts
      · exact ⟨t, ht, hst.resolve_left hne⟩
      · exact absurd hts hnot
    have hcne : c.Nonempty := Set.ne_empty_iff_nonempty.1 hce
    let F : c → Set X := fun s ↦ s.val.side ∪ {s.val.pt}
    have hF_cl : ∀ s : c, IsClosed (F s) := fun s ↦ isOpen_compl_iff.1 s.val.open_other
    have hF_ne : ∀ s : c, (F s).Nonempty := fun s ↦ ⟨s.val.pt, Or.inr rfl⟩
    have hF_dir : Directed (· ⊇ ·) F := by
      intro s₁ s₂
      by_cases heq : s₁ = s₂
      · exact ⟨s₁, Subset.rfl, heq ▸ Subset.rfl⟩
      · rcases hc s₁.property s₂.property (fun h ↦ heq (Subtype.ext h)) with h12 | h21
        · have hsub : F s₂ ⊆ F s₁ :=
            (sideIn_nest s₁.val s₂.val (h12.resolve_left fun h ↦ heq (Subtype.ext h))).trans
              subset_union_left
          exact ⟨s₂, hsub, Subset.rfl⟩
        · have hsub : F s₁ ⊆ F s₂ :=
            (sideIn_nest s₂.val s₁.val (h21.resolve_left fun h ↦ heq (Subtype.ext h.symm))).trans
              subset_union_left
          exact ⟨s₁, Subset.rfl, hsub⟩
    have : Nonempty c := hcne.to_subtype
    obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
      F hF_dir hF_ne (fun s ↦ (hF_cl s).isCompact) hF_cl
    have hy_side : ∀ s ∈ c, y ∈ s.side := by
      intro s hs
      obtain ⟨t, ht, hts⟩ := hno_top s hs
      exact sideIn_nest s t hts (mem_iInter.1 hy ⟨t, ht⟩)
    obtain ⟨s₀, hs₀⟩ := hcne
    have hyU : y ∈ U := s₀.side_sub (hy_side s₀ hs₀)
    exact ⟨mk y hyU, fun s hs ↦ Or.inr (by rw [hmk_pt]; exact hy_side s hs)⟩
  obtain ⟨m, hm⟩ := exists_maximal_of_chains_bounded hchain_ub (fun {a b c} ↦ hr_trans a b c)
  obtain ⟨z, hz⟩ := m.ne_side
  have hzU : z ∈ U := m.side_sub hz
  have hback : r (mk z hzU) m := hm (mk z hzU) (Or.inr (by rw [hmk_pt]; exact hz))
  rcases hback with heq | hmem
  · have hmz : m.pt = z := by rw [← heq, hmk_pt]
    exact m.pt_not_mem (hmz.symm ▸ hz)
  · exact m.pt_not_mem (sideIn_nest m (mk z hzU) (by rw [hmk_pt]; exact hz)
      (Or.inl (sideIn_nest (mk z hzU) m hmem (Or.inr rfl))))

/-- **Whyburn's theorem:** every nontrivial compact connected Hausdorff space has at least two
distinct non-cut points. -/
theorem exists_two_nonCutPoints_of_compact_connected_t2 {X : Type u} [TopologicalSpace X]
    [CompactSpace X] [PreconnectedSpace X] [T2Space X] (hne : ¬Subsingleton X) :
    ∃ a b : X, a ≠ b ∧ IsPreconnected (({a} : Set X)ᶜ) ∧ IsPreconnected (({b} : Set X)ᶜ) := by
  by_cases hall : ∀ x : X, IsPreconnected (({x} : Set X)ᶜ)
  · rw [not_subsingleton_iff_nontrivial] at hne
    obtain ⟨a, b, hab⟩ := hne
    exact ⟨a, b, hab, hall a, hall b⟩
  · push Not at hall
    obtain ⟨p, hpcut⟩ := hall
    obtain ⟨U, V, hUo, hVo, hUne, hVne, hdisj, hpart⟩ :=
      exists_separation_of_not_isPreconnected isClosed_singleton hpcut
    obtain ⟨a, haU, ha⟩ := exists_nonCutPoint_in_side hUo hVo hUne hdisj hpart
    obtain ⟨b, hbV, hb⟩ :=
      exists_nonCutPoint_in_side hVo hUo hVne hdisj.symm (union_comm U V ▸ hpart)
    exact ⟨a, b, fun hab ↦ Set.disjoint_left.1 hdisj haU (hab ▸ hbV), ha, hb⟩

end NonCutPoints

/-! ### Moore's arc characterisation -/

section MooreArc

/-- The order topology generated by a `LinearOrder` is Hausdorff (`T2Space`). -/
private lemma t2Space_orderTopology {X : Type u} [o : LinearOrder X] :
    @T2Space X (@Preorder.topology X o.toPreorder) := by
  let t : TopologicalSpace X := @Preorder.topology X o.toPreorder
  have hIoi : ∀ a : X, @IsOpen X t (Ioi a) := fun a ↦
    TopologicalSpace.isOpen_generateFrom_of_mem ⟨a, Or.inl rfl⟩
  have hIio : ∀ a : X, @IsOpen X t (Iio a) := fun a ↦
    TopologicalSpace.isOpen_generateFrom_of_mem ⟨a, Or.inr rfl⟩
  refine @T2Space.mk X t fun x y hxy ↦ ?_
  have hlt_case : ∀ u v : X, u < v →
      ∃ U V : Set X, @IsOpen X t U ∧ @IsOpen X t V ∧ u ∈ U ∧ v ∈ V ∧ Disjoint U V := by
    intro u v huv
    by_cases hex : ∃ z : X, u < z ∧ z < v
    · obtain ⟨z, huz, hzv⟩ := hex
      refine ⟨Iio z, Ioi z, hIio z, hIoi z, huz, hzv, ?_⟩
      exact Set.disjoint_left.2 fun w h1 h2 ↦ lt_asymm h1 h2
    · push Not at hex
      refine ⟨Iio v, Ioi u, hIio v, hIoi u, huv, huv, ?_⟩
      refine Set.disjoint_left.2 fun w hwv huw ↦ ?_
      exact (not_lt.2 (hex w huw)) hwv
  rcases lt_or_gt_of_ne hxy with hlt | hgt
  · exact hlt_case x y hlt
  · obtain ⟨U, V, hUo, hVo, hyU, hxV, hd⟩ := hlt_case y x hgt
    exact ⟨V, U, hVo, hUo, hxV, hyU, hd.symm⟩

/-- A compact topology in which all open rays of a `LinearOrder` are open equals the order
topology. -/
private lemma orderTopology_of_open_rays {X : Type u} [tX : TopologicalSpace X] [CompactSpace X]
    (o : LinearOrder X)
    (hIoi : ∀ c : X, @IsOpen X tX (@Ioi X o.toPreorder c))
    (hIio : ∀ c : X, @IsOpen X tX (@Iio X o.toPreorder c)) :
    @OrderTopology X tX o.toPreorder := by
  have hT2Ord : @T2Space X (@Preorder.topology X o.toPreorder) := @t2Space_orderTopology X o
  have hcont : @Continuous X X tX (@Preorder.topology X o.toPreorder) id :=
    continuous_generateFrom_iff.2 (by
      rintro s ⟨c, rfl | rfl⟩
      · exact hIoi c
      · exact hIio c)
  let e : @Homeomorph X X tX (@Preorder.topology X o.toPreorder) :=
    @Continuous.homeoOfEquivCompactToT2 X X tX (@Preorder.topology X o.toPreorder) _ hT2Ord
      (Equiv.refl X) hcont
  have htop : tX = @Preorder.topology X o.toPreorder := by
    refine TopologicalSpace.ext (funext fun S ↦ propext ⟨fun hS ↦ ?_, fun hS ↦ ?_⟩)
    · exact @IsOpen.preimage X X (@Preorder.topology X o.toPreorder) tX id
        (@Homeomorph.continuous_invFun X X tX (@Preorder.topology X o.toPreorder) e) S hS
    · exact @IsOpen.preimage X X tX (@Preorder.topology X o.toPreorder) id
        (@Homeomorph.continuous_toFun X X tX (@Preorder.topology X o.toPreorder) e) S hS
  exact ⟨htop⟩

/-- Helper for Moore's arc theorem: given open rays `L, R` partitioning `{x}ᶜ` with `a ∈ L x`
(`x ≠ a`) and `b ∈ R x` (`x ≠ b`), prove nesting and symmetry. -/
private lemma separation_rays_nest_symm {X : Type u} [TopologicalSpace X] [PreconnectedSpace X]
    {a b : X} (hab : a ≠ b) (hb_nc : IsPreconnected (({b} : Set X)ᶜ))
    (L R : X → Set X) (hLo : ∀ x, IsOpen (L x)) (hRo : ∀ x, IsOpen (R x))
    (hLRd : ∀ x, Disjoint (L x) (R x)) (hLRp : ∀ x, L x ∪ R x = ({x} : Set X)ᶜ)
    (haL : ∀ x, x ≠ a → a ∈ L x) (hbR : ∀ x, x ≠ b → b ∈ R x) :
    (∀ x y : X, x ∈ L y → R y ∪ {y} ⊆ R x ∧ L x ∪ {x} ⊆ L y) ∧
    (∀ x y : X, x ∈ L y ↔ y ∈ R x) := by
  have hnotL : ∀ x, x ∉ L x := fun x h ↦ by
    have : x ∈ L x ∪ R x := Or.inl h; rw [hLRp x] at this; exact this rfl
  have hnotR : ∀ x, x ∉ R x := fun x h ↦ by
    have : x ∈ L x ∪ R x := Or.inr h; rw [hLRp x] at this; exact this rfl
  have hnest : ∀ x y : X, x ∈ L y → R y ∪ {y} ⊆ R x ∧ L x ∪ {x} ⊆ L y := by
    intro x y hxy
    have hxy_ne : x ≠ y := fun h ↦ hnotL y (h ▸ hxy)
    have hRy_conn : IsPreconnected (R y ∪ {y}) :=
      (isClosed_and_isPreconnected_side (hRo y) (hLo y) (hLRd y).symm
        (union_comm _ _ ▸ hLRp y)).2
    have hRy_sub : R y ∪ {y} ⊆ L x ∪ R x := by
      rw [hLRp x]
      rintro z (hzR | hzy) hzx
      · exact Set.disjoint_left.1 (hLRd y) (hzx ▸ hxy) hzR
      · exact hxy_ne (hzx.symm.trans hzy)
    have hRy_Rx : R y ∪ {y} ⊆ R x := by
      by_cases hxb : x = b
      · exfalso
        have hyb : y ≠ b := fun h ↦ hxy_ne (hxb.trans h.symm)
        exact Set.disjoint_left.1 (hLRd y) (hxb ▸ hxy) (hbR y hyb)
      · by_cases hyb : y = b
        · rintro z (hzR | hzy)
          · have hbe : R b = ∅ := by
              by_contra hne
              obtain ⟨w₀, hw₀⟩ := Set.ne_empty_iff_nonempty.1 hne
              have haLb : a ∈ L b := haL b hab.symm
              have ha_c : a ∈ ({b} : Set X)ᶜ := fun h ↦ hab h
              have hw_c : w₀ ∈ ({b} : Set X)ᶜ := fun h ↦ hnotR b (h ▸ hw₀)
              obtain ⟨w, _, hwL, hwR⟩ := hb_nc (L b) (R b) (hLo b) (hRo b) (hLRp b).ge
                ⟨a, ha_c, haLb⟩ ⟨w₀, hw_c, hw₀⟩
              exact Set.disjoint_left.1 (hLRd b) hwL hwR
            exact absurd (hyb ▸ hzR) (hbe ▸ notMem_empty z)
          · exact hzy.symm ▸ hyb ▸ hbR x hxb
        · by_contra hnot; rw [not_subset] at hnot
          obtain ⟨w, hwRy, hwRx⟩ := hnot
          have hwLx : w ∈ L x := (hRy_sub hwRy).resolve_right hwRx
          obtain ⟨q, _, hqL, hqR⟩ := hRy_conn (L x) (R x) (hLo x) (hRo x) hRy_sub
            ⟨w, hwRy, hwLx⟩ ⟨b, Or.inl (hbR y hyb), hbR x hxb⟩
          exact Set.disjoint_left.1 (hLRd x) hqL hqR
    refine ⟨hRy_Rx, ?_⟩
    rintro z (hzL | hzx)
    · have hzy : z ≠ y := fun h ↦ Set.disjoint_left.1 (hLRd x) hzL (hRy_Rx (Or.inr h))
      have hzLR : z ∈ L y ∪ R y := by rw [hLRp y]; exact hzy
      exact hzLR.resolve_right fun hzR ↦ Set.disjoint_left.1 (hLRd x) hzL (hRy_Rx (Or.inl hzR))
    · exact hzx.symm ▸ hxy
  refine ⟨hnest, fun x y ↦ ⟨fun h ↦ (hnest x y h).1 (Or.inr rfl), fun h ↦ ?_⟩⟩
  have hxy : x ≠ y := fun heq ↦ hnotR x (heq ▸ h)
  have hxLR : x ∈ L y ∪ R y := by rw [hLRp y]; exact hxy
  rcases hxLR with hxL | hxR
  · exact hxL
  · exfalso
    have hLx_conn : IsPreconnected (L x ∪ {x}) :=
      (isClosed_and_isPreconnected_side (hLo x) (hRo x) (hLRd x) (hLRp x)).2
    have hyLx : y ∉ L x ∪ {x} := by
      rintro (hyL | hyx)
      · exact Set.disjoint_left.1 (hLRd x) hyL h
      · exact hxy hyx.symm
    have hLx_sub : L x ∪ {x} ⊆ L y ∪ R y := by
      rw [hLRp y]; intro z hz hzy; exact hyLx (hzy ▸ hz)
    have hLx_Ry : L x ∪ {x} ⊆ R y := by
      by_contra hnot; rw [not_subset] at hnot
      obtain ⟨w, hwLx, hwRy⟩ := hnot
      have hwLy : w ∈ L y := (hLx_sub hwLx).resolve_right hwRy
      obtain ⟨q, _, hqL, hqR⟩ := hLx_conn (L y) (R y) (hLo y) (hRo y) hLx_sub
        ⟨w, hwLx, hwLy⟩ ⟨x, Or.inr rfl, hxR⟩
      exact Set.disjoint_left.1 (hLRd y) hqL hqR
    by_cases hxa : x = a
    · have hya : y ≠ a := fun h' ↦ hxy (hxa.trans h'.symm)
      exact Set.disjoint_left.1 (hLRd y) (haL y hya) (hxa ▸ hxR)
    · by_cases hya : y = a
      · have h1 : a ∈ R y := hLx_Ry (Or.inl (haL x hxa))
        rw [hya] at h1
        exact hnotR a h1
      · exact Set.disjoint_left.1 (hLRd y) (haL y hya) (hLx_Ry (Or.inl (haL x hxa)))

/-- **Moore's theorem (orderability form):** every compact connected Hausdorff space with at most
two non-cut points is linearly orderable (`LinearOrder` + `OrderTopology`). -/
theorem linearlyOrderable_of_compact_connected_t2_atMostTwoNonCutPoints {X : Type u}
    [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [T2Space X]
    (h : ∃ a b : X, ∀ x : X, x ≠ a → x ≠ b → ¬IsPreconnected (({x} : Set X)ᶜ)) :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
  classical
  by_cases hss : Subsingleton X
  · let o : LinearOrder X :=
      { le := fun _ _ ↦ True
        lt := fun _ _ ↦ False
        le_refl := fun _ ↦ trivial
        le_trans := fun _ _ _ _ _ ↦ trivial
        lt_iff_le_not_ge := fun _ _ ↦ by simp
        le_antisymm := fun _ _ _ _ ↦ Subsingleton.elim _ _
        le_total := fun _ _ ↦ Or.inl trivial
        toDecidableLE := Classical.decRel _ }
    exact ⟨o, ⟨Subsingleton.elim _ _⟩⟩
  obtain ⟨a₀, b₀, hcut₀⟩ := h
  obtain ⟨a, b, hab, ha_nc, hb_nc⟩ := exists_two_nonCutPoints_of_compact_connected_t2 hss
  have hall_cut : ∀ x : X, x ≠ a → x ≠ b → ¬IsPreconnected (({x} : Set X)ᶜ) := by
    intro x hxa hxb
    have ha_in : a = a₀ ∨ a = b₀ := by
      by_contra hnot; push Not at hnot; exact hcut₀ a hnot.1 hnot.2 ha_nc
    have hb_in : b = a₀ ∨ b = b₀ := by
      by_contra hnot; push Not at hnot; exact hcut₀ b hnot.1 hnot.2 hb_nc
    have hx_ne : x ≠ a₀ ∧ x ≠ b₀ := by
      rcases ha_in with rfl | rfl <;> rcases hb_in with rfl | rfl
      · exact absurd rfl hab
      · exact ⟨hxa, hxb⟩
      · exact ⟨hxb, hxa⟩
      · exact absurd rfl hab
    exact hcut₀ x hx_ne.1 hx_ne.2
  have hex_ray : ∀ x : X, ∃ L R : Set X,
      IsOpen L ∧ IsOpen R ∧ Disjoint L R ∧ L ∪ R = ({x} : Set X)ᶜ ∧
      (x ≠ a → a ∈ L) ∧ (x ≠ b → b ∈ R) := by
    intro x
    by_cases hxa : x = a
    · rw [hxa]
      exact ⟨∅, ({a} : Set X)ᶜ, isOpen_empty, isClosed_singleton.isOpen_compl,
        empty_disjoint _, empty_union _, fun h ↦ absurd rfl h, fun h ↦ h.symm⟩
    · by_cases hxb : x = b
      · rw [hxb]
        exact ⟨({b} : Set X)ᶜ, ∅, isClosed_singleton.isOpen_compl, isOpen_empty,
          disjoint_empty _, union_empty _, fun h ↦ h.symm, fun h ↦ absurd rfl h⟩
      · obtain ⟨U, V, hUo, hVo, hUne, hVne, hdisj, hpart⟩ :=
          exists_separation_of_not_isPreconnected isClosed_singleton (hall_cut x hxa hxb)
        obtain ⟨u, huU, hu_nc⟩ := exists_nonCutPoint_in_side hUo hVo hUne hdisj hpart
        obtain ⟨v, hvV, hv_nc⟩ :=
          exists_nonCutPoint_in_side hVo hUo hVne hdisj.symm (union_comm U V ▸ hpart)
        have huv : u ≠ v := fun heq ↦ Set.disjoint_left.1 hdisj huU (heq ▸ hvV)
        have hu_ab : u = a ∨ u = b := by
          by_contra hnot; push Not at hnot; exact hall_cut u hnot.1 hnot.2 hu_nc
        have hv_ab : v = a ∨ v = b := by
          by_contra hnot; push Not at hnot; exact hall_cut v hnot.1 hnot.2 hv_nc
        rcases hu_ab with rfl | rfl <;> rcases hv_ab with rfl | rfl
        · exact absurd rfl huv
        · exact ⟨U, V, hUo, hVo, hdisj, hpart, fun _ ↦ huU, fun _ ↦ hvV⟩
        · exact ⟨V, U, hVo, hUo, hdisj.symm, union_comm U V ▸ hpart, fun _ ↦ hvV, fun _ ↦ huU⟩
        · exact absurd rfl huv
  choose L R hLo hRo hLRd hLRp haL hbR using hex_ray
  obtain ⟨hnest, hsymm⟩ := separation_rays_nest_symm hab hb_nc L R hLo hRo hLRd hLRp haL hbR
  have hnotL : ∀ x, x ∉ L x := fun x h ↦ by
    have : x ∈ L x ∪ R x := Or.inl h; rw [hLRp x] at this; exact this rfl
  let o : LinearOrder X :=
    { le := fun x y ↦ x = y ∨ x ∈ L y
      lt := fun x y ↦ x ∈ L y
      le_refl := fun _ ↦ Or.inl rfl
      le_trans := fun x y z hxy hyz ↦ by
        rcases hxy with rfl | h1
        · exact hyz
        · rcases hyz with rfl | h2
          · exact Or.inr h1
          · exact Or.inr ((hnest y z h2).2 (Or.inl h1))
      lt_iff_le_not_ge := fun x y ↦ ⟨fun h ↦ ⟨Or.inr h, fun h2 ↦ by
          rcases h2 with hxy | h3
          · exact hnotL y (hxy ▸ h)
          · exact Set.disjoint_left.1 (hLRd x) h3 ((hsymm x y).1 h)⟩,
        fun ⟨h1, h2⟩ ↦ h1.resolve_left fun heq ↦ h2 (Or.inl heq.symm)⟩
      le_antisymm := fun x y h1 h2 ↦ by
        rcases h1 with rfl | h1'
        · rfl
        · rcases h2 with rfl | h2'
          · rfl
          · exact absurd h2' (fun h ↦ Set.disjoint_left.1 (hLRd x) h ((hsymm x y).1 h1'))
      le_total := fun x y ↦ by
        by_cases hxy : x = y
        · exact Or.inl (Or.inl hxy)
        · have hxLR : x ∈ L y ∪ R y := by rw [hLRp y]; exact hxy
          rcases hxLR with hxL | hxR
          · exact Or.inl (Or.inr hxL)
          · exact Or.inr (Or.inr ((hsymm y x).2 hxR))
      toDecidableLE := Classical.decRel _ }
  refine ⟨o, orderTopology_of_open_rays o (fun c ↦ ?_) (fun c ↦ ?_)⟩
  · have heq : @Ioi X o.toPreorder c = R c := by
      ext x; change c ∈ L x ↔ x ∈ R c; exact hsymm c x
    rw [heq]; exact hRo c
  · have heq : @Iio X o.toPreorder c = L c := rfl
    rw [heq]; exact hLo c

/-- **Moore's arc characterisation:** every nontrivial compact connected separable Hausdorff space
with at most two non-cut points is homeomorphic to `unitInterval`. -/
theorem nonempty_homeomorph_unitInterval_of_compact_connected_separable_t2_atMostTwoNonCutPoints
    {X : Type u} [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SeparableSpace X]
    [T2Space X] (hne : ¬Subsingleton X)
    (h : ∃ a b : X, ∀ x : X, x ≠ a → x ≠ b → ¬IsPreconnected (({x} : Set X)ᶜ)) :
    Nonempty (X ≃ₜ unitInterval) :=
  compact_connected_separable_lots_nontrivial
    (linearlyOrderable_of_compact_connected_t2_atMostTwoNonCutPoints h) hne

end MooreArc

/-! ### Moore's circle characterisation -/

section MooreCircle

/-- If every pair of distinct points disconnects a compact connected Hausdorff space, then no
single point is a cut point. -/
private lemma no_cutPoint_of_everyPairDisconnects {X : Type u} [TopologicalSpace X]
    [CompactSpace X] [PreconnectedSpace X] [T2Space X]
    (h : ∀ a b : X, a ≠ b → ¬IsPreconnected (({a, b} : Set X)ᶜ)) (p : X) :
    IsPreconnected (({p} : Set X)ᶜ) := by
  by_contra hcut
  obtain ⟨U, V, hUo, hVo, hUne, hVne, hdisj, hpart⟩ :=
    exists_separation_of_not_isPreconnected isClosed_singleton hcut
  have hUp := isClosed_and_isPreconnected_side hUo hVo hdisj hpart
  have hVp := isClosed_and_isPreconnected_side hVo hUo hdisj.symm (union_comm U V ▸ hpart)
  have hpU : p ∉ U := fun hp ↦ by
    have : p ∈ U ∪ V := Or.inl hp; rw [hpart] at this; exact this rfl
  have hpV : p ∉ V := fun hp ↦ by
    have : p ∈ U ∪ V := Or.inr hp; rw [hpart] at this; exact this rfl
  have hex_nc : ∀ (W : Set X), IsClosed (W ∪ {p}) → IsPreconnected (W ∪ {p}) → W.Nonempty →
      p ∉ W → ∃ a ∈ W, IsPreconnected ((W ∪ {p}) \ {a}) := by
    intro W hWcl hWpc ⟨w, hwW⟩ hpW
    have : CompactSpace (W ∪ {p} : Set X) := isCompact_iff_compactSpace.1 hWcl.isCompact
    have : PreconnectedSpace (W ∪ {p} : Set X) := isPreconnected_iff_preconnectedSpace.1 hWpc
    have hns : ¬Subsingleton (W ∪ {p} : Set X) := fun hss ↦ by
      have hw_eq : w = p := congrArg Subtype.val (hss.elim ⟨w, Or.inl hwW⟩ ⟨p, Or.inr rfl⟩)
      exact hpW (hw_eq ▸ hwW)
    obtain ⟨a₁, a₂, ha₁₂, hnc₁, hnc₂⟩ :=
      exists_two_nonCutPoints_of_compact_connected_t2 (X := (W ∪ {p} : Set X)) hns
    have hpick : ∃ a : (W ∪ {p} : Set X),
        a.val ∈ W ∧ IsPreconnected (({a} : Set (W ∪ {p} : Set X))ᶜ) := by
      by_cases h1 : a₁.val = p
      · have h2 : a₂.val ≠ p := fun h2 ↦ ha₁₂ (Subtype.ext (h1.trans h2.symm))
        exact ⟨a₂, a₂.property.resolve_right h2, hnc₂⟩
      · exact ⟨a₁, a₁.property.resolve_right h1, hnc₁⟩
    obtain ⟨a, haW, hnca⟩ := hpick
    refine ⟨a.val, haW, ?_⟩
    have heq : (W ∪ {p}) \ {a.val} = Subtype.val '' (({a} : Set (W ∪ {p} : Set X))ᶜ) := by
      ext x; constructor
      · rintro ⟨hx, hxa⟩; exact ⟨⟨x, hx⟩, fun h ↦ hxa (congrArg Subtype.val h), rfl⟩
      · rintro ⟨⟨x, hx⟩, hxa, rfl⟩; exact ⟨hx, fun h ↦ hxa (Subtype.ext h)⟩
    rw [heq]
    exact hnca.image Subtype.val continuous_subtypeVal.continuousOn
  obtain ⟨a, haU, hUa⟩ := hex_nc U hUp.1 hUp.2 hUne hpU
  obtain ⟨b, hbV, hVb⟩ := hex_nc V hVp.1 hVp.2 hVne hpV
  have hab : a ≠ b := fun heq ↦ Set.disjoint_left.1 hdisj haU (heq ▸ hbV)
  have hunion : ((U ∪ {p}) \ {a}) ∪ ((V ∪ {p}) \ {b}) = ({a, b} : Set X)ᶜ := by
    ext x; constructor
    · rintro (⟨hxUp, hxa⟩ | ⟨hxVp, hxb⟩) (h1 | h2)
      · exact hxa h1
      · rcases hxUp with hbU | hbp
        · exact Set.disjoint_left.1 hdisj (h2 ▸ hbU) hbV
        · exact hpV (h2.symm.trans hbp ▸ hbV)
      · rcases hxVp with haV | hap
        · exact Set.disjoint_left.1 hdisj haU (h1 ▸ haV)
        · exact hpU (h1.symm.trans hap ▸ haU)
      · exact hxb h2
    · intro hx
      have hxa : x ≠ a := fun h1 ↦ hx (Or.inl h1)
      have hxb : x ≠ b := fun h1 ↦ hx (Or.inr h1)
      by_cases hxp : x = p
      · exact Or.inl ⟨Or.inr hxp, hxa⟩
      · have hxUV : x ∈ U ∪ V := by rw [hpart]; exact hxp
        rcases hxUV with hxU | hxV
        · exact Or.inl ⟨Or.inl hxU, hxa⟩
        · exact Or.inr ⟨Or.inl hxV, hxb⟩
  have hp_inter : p ∈ ((U ∪ {p}) \ {a}) ∩ ((V ∪ {p}) \ {b}) :=
    ⟨⟨Or.inr rfl, fun h ↦ hpU (h ▸ haU)⟩, ⟨Or.inr rfl, fun h ↦ hpV (h ▸ hbV)⟩⟩
  exact h a b hab (hunion ▸ hUa.union p hp_inter.1 hp_inter.2 hVb)

/-- In a `T₁` space with no cut points, if `{a, b}ᶜ = U ⊔ V`, then `U ∪ {a}` is connected. -/
private lemma isPreconnected_side_union_singleton {X : Type u} [TopologicalSpace X] [T1Space X]
    (hnc : ∀ p : X, IsPreconnected (({p} : Set X)ᶜ))
    {a b : X} (hab : a ≠ b) {U V : Set X} (hUo : IsOpen U) (hVo : IsOpen V)
    (hdisj : Disjoint U V) (hpart : U ∪ V = ({a, b} : Set X)ᶜ) :
    IsPreconnected (U ∪ {a}) := by
  have haV : a ∉ V := fun ha ↦ by
    have : a ∈ U ∪ V := Or.inr ha; rw [hpart] at this; exact this (Or.inl rfl)
  have hbV : b ∉ V := fun hb ↦ by
    have : b ∈ U ∪ V := Or.inr hb; rw [hpart] at this; exact this (Or.inr rfl)
  have hbU : b ∉ U := fun hb ↦ by
    have : b ∈ U ∪ V := Or.inl hb; rw [hpart] at this; exact this (Or.inr rfl)
  have hUcl : IsClosed (U ∪ {a, b}) := isOpen_compl_iff.1 (by
    have heq : (U ∪ {a, b})ᶜ = V := by
      ext z; constructor
      · intro hz
        have hzab : z ∈ ({a, b} : Set X)ᶜ := fun hm ↦ hz (Or.inr hm)
        rw [← hpart] at hzab
        exact hzab.resolve_left fun hzU ↦ hz (Or.inl hzU)
      · rintro hzV (hzU | hza | hzb)
        · exact Set.disjoint_left.1 hdisj hzU hzV
        · exact haV (hza ▸ hzV)
        · exact hbV (hzb ▸ hzV)
    exact heq ▸ hVo)
  intro O₁ O₂ hO₁o hO₂o hcov ⟨x₁, hx₁, hx₁O₁⟩ ⟨x₂, hx₂, hx₂O₂⟩
  by_contra hO12
  rw [not_nonempty_iff_eq_empty] at hO12
  have hdisjO : ∀ x ∈ U ∪ {a}, ¬(x ∈ O₁ ∧ x ∈ O₂) := fun x hx hm ↦
    Set.eq_empty_iff_forall_notMem.1 hO12 x ⟨hx, hm⟩
  have hcase : ∀ (P Q : Set X), IsOpen P → IsOpen Q → U ∪ {a} ⊆ P ∪ Q →
      (∀ x ∈ U ∪ {a}, ¬(x ∈ P ∧ x ∈ Q)) → a ∈ P → ((U ∪ {a}) ∩ Q).Nonempty → False := by
    intro P Q hPo hQo hcov' hdisj' haP ⟨y, hyU, hyQ⟩
    have hyU' : y ∈ U := hyU.resolve_right fun hya ↦ hdisj' a (Or.inr rfl) ⟨haP, hya ▸ hyQ⟩
    have hQ1 : IsOpen (Q ∩ U) := hQo.inter hUo
    have hQ1_cl : IsClosed ((Q ∩ U) ∪ {b}) := by
      rw [← closure_subset_iff_isClosed]
      intro z hz
      have hzA : z ∈ U ∪ {a, b} := hUcl.closure_subset (closure_mono (union_subset
        (inter_subset_right.trans subset_union_left)
        (singleton_subset_iff.2 (Or.inr (Or.inr rfl)))) hz)
      by_cases hzb : z = b
      · exact Or.inr hzb
      · left
        have hzUa : z ∈ U ∪ {a} := by
          rcases hzA with hz1 | hza | hzb'
          · exact Or.inl hz1
          · exact Or.inr hza
          · exact absurd hzb' hzb
        have hzP : z ∉ P := fun hzP ↦ by
          obtain ⟨w, ⟨hwP, hwb⟩, hwQ⟩ := mem_closure_iff.1 hz (P ∩ ({b} : Set X)ᶜ)
            (hPo.inter isClosed_singleton.isOpen_compl) ⟨hzP, hzb⟩
          rcases hwQ with ⟨hwQ', hw1⟩ | hwb'
          · exact hdisj' w (Or.inl hw1) ⟨hwP, hwQ'⟩
          · exact hwb hwb'
        exact ⟨(hcov' hzUa).resolve_left hzP, hzUa.resolve_right fun hza ↦ hzP (hza ▸ haP)⟩
    have hcov_b : ({b} : Set X)ᶜ ⊆ (Q ∩ U) ∪ ((Q ∩ U) ∪ {b})ᶜ := fun z hz ↦ by
      by_cases hzm : z ∈ Q ∩ U
      · exact Or.inl hzm
      · exact Or.inr fun hm ↦ hm.elim hzm hz
    obtain ⟨q, _, hq1, hq2⟩ := hnc b (Q ∩ U) ((Q ∩ U) ∪ {b})ᶜ hQ1 hQ1_cl.isOpen_compl hcov_b
      ⟨y, fun hyb ↦ hbU (hyb ▸ hyU'), hyQ, hyU'⟩
      ⟨a, hab, fun hm ↦ hm.elim (fun h ↦ hdisj' a (Or.inr rfl) ⟨haP, h.1⟩) hab⟩
    exact hq2 (Or.inl hq1)
  rcases hcov (Or.inr rfl) with ha1 | ha2
  · exact hcase O₁ O₂ hO₁o hO₂o hcov hdisjO ha1 ⟨x₂, hx₂, hx₂O₂⟩
  · exact hcase O₂ O₁ hO₂o hO₁o (union_comm O₁ O₂ ▸ hcov)
      (fun x hx ⟨h1, h2⟩ ↦ hdisjO x hx ⟨h2, h1⟩) ha2 ⟨x₁, hx₁, hx₁O₁⟩

/-- Splitting a homeomorph of `unitInterval` at a point strictly between `e a'` and `e b'`. -/
private lemma bridge_split_of_unitInterval {X : Type u} [TopologicalSpace X] {B : Set X}
    {a b : X} (haB : a ∈ B) (hbB : b ∈ B) (e : B ≃ₜ unitInterval)
    (h_lt : (e ⟨a, haB⟩).val < (e ⟨b, hbB⟩).val) :
    ∃ y ∈ B \ {a, b}, ∃ P Q : Set X,
      P ∪ Q = B \ {y} ∧ IsPreconnected P ∧ IsPreconnected Q ∧ a ∈ P ∧ b ∈ Q := by
  let a' : B := ⟨a, haB⟩
  let b' : B := ⟨b, hbB⟩
  let t₁ := ((e a').val + (e b').val) / 2
  have ht₁ : t₁ ∈ Ioo (0 : ℝ) 1 :=
    ⟨by dsimp [t₁]; linarith [(e a').property.1, h_lt],
     by dsimp [t₁]; linarith [(e b').property.2, h_lt]⟩
  let t₁' : unitInterval := ⟨t₁, ht₁.1.le, ht₁.2.le⟩
  let y : B := e.symm t₁'
  have hya : y.val ≠ a := fun h ↦ by
    have h1 : (e a').val = t₁ := by
      have : e y = e a' := congrArg e (Subtype.ext h)
      rw [e.apply_symm_apply] at this
      exact (congrArg Subtype.val this).symm
    dsimp [t₁] at h1; linarith
  have hyb : y.val ≠ b := fun h ↦ by
    have h1 : (e b').val = t₁ := by
      have : e y = e b' := congrArg e (Subtype.ext h)
      rw [e.apply_symm_apply] at this
      exact (congrArg Subtype.val this).symm
    dsimp [t₁] at h1; linarith
  let L₁ : Set unitInterval := Subtype.val ⁻¹' Iio t₁
  let R₁ : Set unitInterval := Subtype.val ⁻¹' Ioi t₁
  have hL₁_pc : IsPreconnected L₁ := isPreconnected_of_image_subtypeVal (by
    have hsub : Subtype.val '' L₁ = Ico (0 : ℝ) t₁ := by
      ext t; exact ⟨fun ⟨⟨_, ht⟩, hlt, h⟩ ↦ h ▸ ⟨ht.1, hlt⟩,
        fun ⟨h0, hlt⟩ ↦ ⟨⟨t, h0, hlt.le.trans ht₁.2.le⟩, hlt, rfl⟩⟩
    rw [hsub]; exact isPreconnected_Ico)
  have hR₁_pc : IsPreconnected R₁ := isPreconnected_of_image_subtypeVal (by
    have hsub : Subtype.val '' R₁ = Ioc t₁ 1 := by
      ext t; exact ⟨fun ⟨⟨_, ht⟩, hgt, h⟩ ↦ h ▸ ⟨hgt, ht.2⟩,
        fun ⟨hgt, h1⟩ ↦ ⟨⟨t, ht₁.1.le.trans hgt.le, h1⟩, hgt, rfl⟩⟩
    rw [hsub]; exact isPreconnected_Ioc)
  refine ⟨y.val, ⟨y.property, fun hm ↦ hm.elim hya hyb⟩,
    (Subtype.val ∘ e.symm) '' L₁, (Subtype.val ∘ e.symm) '' R₁, ?_,
    hL₁_pc.image _ (continuous_subtypeVal.comp e.symm.continuous).continuousOn,
    hR₁_pc.image _ (continuous_subtypeVal.comp e.symm.continuous).continuousOn,
    ⟨e a', show (e a').val < t₁ by dsimp [t₁]; linarith,
      congrArg Subtype.val (e.symm_apply_apply a')⟩,
    ⟨e b', show t₁ < (e b').val by dsimp [t₁]; linarith,
      congrArg Subtype.val (e.symm_apply_apply b')⟩⟩
  ext z; constructor
  · rintro (⟨t, ht, rfl⟩ | ⟨t, ht, rfl⟩)
    · exact ⟨(e.symm t).property, fun h ↦ ht.ne (congrArg Subtype.val
        (e.symm.injective (Subtype.ext h)))⟩
    · exact ⟨(e.symm t).property, fun h ↦ ht.ne' (congrArg Subtype.val
        (e.symm.injective (Subtype.ext h)))⟩
  · rintro ⟨hzB, hzy⟩
    have hne_t : (e ⟨z, hzB⟩).val ≠ t₁ := fun h ↦ by
      have h1 : e ⟨z, hzB⟩ = e y := (Subtype.ext h).trans (e.apply_symm_apply t₁').symm
      exact hzy (congrArg Subtype.val (e.injective h1))
    rcases lt_or_gt_of_ne hne_t with hlt | hgt
    · exact Or.inl ⟨e ⟨z, hzB⟩, hlt, congrArg Subtype.val (e.symm_apply_apply _)⟩
    · exact Or.inr ⟨e ⟨z, hzB⟩, hgt, congrArg Subtype.val (e.symm_apply_apply _)⟩

/-- Any compact connected separable Hausdorff space `B` containing two distinct points `a ≠ b` has
a point `y ∈ B \ {a, b}` whose complement is the union of two connected sets containing `a` and
`b` respectively. -/
private lemma exists_bridge_split_point {X : Type u} [TopologicalSpace X] {B : Set X}
    [CompactSpace B] [PreconnectedSpace B] [SeparableSpace B] [T2Space B]
    {a b : X} (hab : a ≠ b) (haB : a ∈ B) (hbB : b ∈ B) :
    ∃ y ∈ B \ {a, b}, ∃ P Q : Set X,
      P ∪ Q = B \ {y} ∧ IsPreconnected P ∧ IsPreconnected Q ∧ a ∈ P ∧ b ∈ Q := by
  let a' : B := ⟨a, haB⟩
  let b' : B := ⟨b, hbB⟩
  have hab' : a' ≠ b' := fun h ↦ hab (congrArg Subtype.val h)
  by_cases hex : ∃ y : B, y ≠ a' ∧ y ≠ b' ∧ IsPreconnected (({y} : Set B)ᶜ)
  · obtain ⟨y, hya, hyb, hpc⟩ := hex
    have hy_mem : y.val ∈ B \ {a, b} :=
      ⟨y.property, fun hm ↦ hm.elim (fun h ↦ hya (Subtype.ext h)) (fun h ↦ hyb (Subtype.ext h))⟩
    have himg : Subtype.val '' (({y} : Set B)ᶜ) = B \ {y.val} := by
      ext z; constructor
      · rintro ⟨⟨z, hzB⟩, hzy, rfl⟩; exact ⟨hzB, fun h ↦ hzy (Subtype.ext h)⟩
      · rintro ⟨hzB, hzy⟩; exact ⟨⟨z, hzB⟩, fun h ↦ hzy (congrArg Subtype.val h), rfl⟩
    have hpcX : IsPreconnected (B \ {y.val}) :=
      himg ▸ hpc.image Subtype.val continuous_subtypeVal.continuousOn
    exact ⟨y.val, hy_mem, B \ {y.val}, B \ {y.val}, union_self _, hpcX, hpcX,
      ⟨haB, fun h ↦ hya (Subtype.ext h.symm)⟩, ⟨hbB, fun h ↦ hyb (Subtype.ext h.symm)⟩⟩
  · push Not at hex
    have hns : ¬Subsingleton B := fun hss ↦ hab' (hss.elim a' b')
    obtain ⟨e⟩ :=
      nonempty_homeomorph_unitInterval_of_compact_connected_separable_t2_atMostTwoNonCutPoints
        hns ⟨a', b', hex⟩
    have hne_val : (e a').val ≠ (e b').val := fun h ↦ hab' (e.injective (Subtype.ext h))
    rcases lt_or_gt_of_ne hne_val with h_lt | h_gt
    · exact bridge_split_of_unitInterval haB hbB e h_lt
    · obtain ⟨y, hy, P, Q, hPQ, hPpc, hQpc, hbP, haQ⟩ :=
        bridge_split_of_unitInterval hbB haB e h_gt
      exact ⟨y, ⟨hy.1, fun hm ↦ hm.elim (fun h ↦ hy.2 (Or.inr h)) (fun h ↦ hy.2 (Or.inl h))⟩,
        Q, P, union_comm Q P ▸ hPQ, hQpc, hPpc, haQ, hbP⟩

/-- Adding two points to a separable open subspace yields a separable subspace. -/
private lemma separableSpace_open_union_pair {X : Type u} [TopologicalSpace X] [SeparableSpace X]
    {U : Set X} (hUo : IsOpen U) (a b : X) : SeparableSpace (U ∪ {a, b} : Set X) := by
  let A : Set X := U ∪ {a, b}
  obtain ⟨D, hDcnt, hDdense⟩ := TopologicalSpace.exists_countable_dense X
  let S : Set A := Subtype.val ⁻¹' (D ∩ U ∪ {a, b})
  refine ⟨⟨S, ?_, ?_⟩⟩
  · exact (hDcnt.mono inter_subset_left |>.union (Set.toFinite {a, b}).countable).preimage
      Subtype.val_injective
  · rw [dense_iff_inter_open]
    intro O hOo ⟨⟨x, hxA⟩, hxO⟩
    rw [isOpen_induced_iff] at hOo
    obtain ⟨W, hWo, rfl⟩ := hOo
    by_cases hxa : x = a
    · exact ⟨⟨a, Or.inr (Or.inl rfl)⟩, hxa ▸ hxO, Or.inr (Or.inl rfl)⟩
    · by_cases hxb : x = b
      · exact ⟨⟨b, Or.inr (Or.inr rfl)⟩, hxb ▸ hxO, Or.inr (Or.inr rfl)⟩
      · have hxU : x ∈ U := by
          rcases hxA with h1 | h2 | h3
          · exact h1
          · exact absurd h2 hxa
          · exact absurd h3 hxb
        obtain ⟨d, hdWU, hdD⟩ := hDdense.inter_open_nonempty (W ∩ U) (hWo.inter hUo) ⟨x, hxO, hxU⟩
        exact ⟨⟨d, Or.inl hdWU.2⟩, hdWU.1, Or.inl ⟨hdD, hdWU.2⟩⟩

/-- Every point of `Ioo (0 : ℝ) 1` is a cut point of `unitInterval`. -/
private lemma not_isPreconnected_compl_unitInterval_interior {t : unitInterval}
    (ht0 : t.val ≠ 0) (ht1 : t.val ≠ 1) : ¬IsPreconnected (({t} : Set unitInterval)ᶜ) := by
  intro hpc
  have ht_pos : 0 < t.val := lt_of_le_of_ne t.property.1 ht0.symm
  have ht_lt : t.val < 1 := lt_of_le_of_ne t.property.2 ht1
  have hcov : ({t} : Set unitInterval)ᶜ ⊆
      (Subtype.val ⁻¹' Iio t.val) ∪ (Subtype.val ⁻¹' Ioi t.val) := fun s hs ↦ by
    rcases lt_or_gt_of_ne (fun h : s.val = t.val ↦ hs (Subtype.ext h)) with hlt | hgt
    · exact Or.inl hlt
    · exact Or.inr hgt
  obtain ⟨w, _, hw1, hw2⟩ := hpc (Subtype.val ⁻¹' Iio t.val) (Subtype.val ⁻¹' Ioi t.val)
    (isOpen_Iio.preimage continuous_subtypeVal) (isOpen_Ioi.preimage continuous_subtypeVal) hcov
    ⟨0, fun h ↦ ht0 (congrArg Subtype.val h).symm, ht_pos⟩
    ⟨1, fun h ↦ ht1 (congrArg Subtype.val h).symm, ht_lt⟩
  exact lt_asymm hw1 hw2

/-- Helper: given a separation `{a, b}ᶜ = W₁ ⊔ W₂` in a space where every pair disconnects `X`,
every point of `W₁` is a cut point of `W₁ ∪ {a, b}`. -/
private lemma cut_of_side_of_everyPairDisconnects {X : Type u} [TopologicalSpace X]
    (h : ∀ x y : X, x ≠ y → ¬IsPreconnected (({x, y} : Set X)ᶜ))
    {a b : X} (hab : a ≠ b) {W₁ W₂ : Set X} (hWd : Disjoint W₁ W₂)
    (hWp : W₁ ∪ W₂ = ({a, b} : Set X)ᶜ)
    [CompactSpace (W₂ ∪ {a, b} : Set X)] [PreconnectedSpace (W₂ ∪ {a, b} : Set X)]
    [SeparableSpace (W₂ ∪ {a, b} : Set X)] [T2Space (W₂ ∪ {a, b} : Set X)]
    (x : (W₁ ∪ {a, b} : Set X)) (hxa : x.val ≠ a) (hxb : x.val ≠ b) :
    ¬IsPreconnected (({x} : Set (W₁ ∪ {a, b} : Set X))ᶜ) := by
  intro hpc
  have hxW₁ : x.val ∈ W₁ := by
    rcases x.property with h1 | h2 | h3
    · exact h1
    · exact absurd h2 hxa
    · exact absurd h3 hxb
  obtain ⟨y, hy, P, Q, hPQ, hPpc, hQpc, haP, hbQ⟩ := exists_bridge_split_point
    (B := W₂ ∪ {a, b}) hab (Or.inr (Or.inl rfl)) (Or.inr (Or.inr rfl))
  have hyW₂ : y ∈ W₂ := hy.1.resolve_right hy.2
  have hxy : x.val ≠ y := fun heq ↦ Set.disjoint_left.1 hWd hxW₁ (heq ▸ hyW₂)
  have hAx_img : Subtype.val '' (({x} : Set (W₁ ∪ {a, b} : Set X))ᶜ) = (W₁ ∪ {a, b}) \ {x.val} := by
    ext z; constructor
    · rintro ⟨⟨z, hz⟩, hzx, rfl⟩; exact ⟨hz, fun h1 ↦ hzx (Subtype.ext h1)⟩
    · rintro ⟨hz, hzx⟩; exact ⟨⟨z, hz⟩, fun h1 ↦ hzx (congrArg Subtype.val h1), rfl⟩
  have hAx_pc : IsPreconnected ((W₁ ∪ {a, b}) \ {x.val}) :=
    hAx_img ▸ hpc.image Subtype.val continuous_subtypeVal.continuousOn
  have h1 : IsPreconnected (((W₁ ∪ {a, b}) \ {x.val}) ∪ P) :=
    hAx_pc.union a ⟨Or.inr (Or.inl rfl), hxa.symm⟩ haP hPpc
  have h2 : IsPreconnected ((((W₁ ∪ {a, b}) \ {x.val}) ∪ P) ∪ Q) :=
    h1.union b (Or.inl ⟨Or.inr (Or.inr rfl), hxb.symm⟩) hbQ hQpc
  have hun : (((W₁ ∪ {a, b}) \ {x.val}) ∪ P) ∪ Q = ({x.val, y} : Set X)ᶜ := by
    rw [union_assoc, hPQ]
    ext z; constructor
    · rintro (⟨hz, hzx⟩ | ⟨hz, hzy⟩) (h1' | h2')
      · exact hzx h1'
      · rcases hz with hy1 | hza | hzb
        · exact Set.disjoint_left.1 hWd (h2' ▸ hy1) hyW₂
        · exact hy.2 (Or.inl (h2'.symm.trans hza))
        · exact hy.2 (Or.inr (h2'.symm.trans hzb))
      · rcases hz with hx2 | hza | hzb
        · exact Set.disjoint_left.1 hWd hxW₁ (h1' ▸ hx2)
        · exact hxa (h1'.symm.trans hza)
        · exact hxb (h1'.symm.trans hzb)
      · exact hzy h2'
    · intro hz
      have hzx : z ≠ x.val := fun h1' ↦ hz (Or.inl h1')
      have hzy : z ≠ y := fun h1' ↦ hz (Or.inr h1')
      by_cases hzab : z ∈ ({a, b} : Set X)
      · exact Or.inl ⟨Or.inr hzab, hzx⟩
      · have hzW : z ∈ W₁ ∪ W₂ := by rw [hWp]; exact hzab
        rcases hzW with hz1 | hz2
        · exact Or.inl ⟨Or.inl hz1, hzx⟩
        · exact Or.inr ⟨Or.inl hz2, hzy⟩
  exact h x.val y hxy (hun ▸ h2)

/-- Helper: re-orient a homeomorphism `C ≃ₜ unitInterval` so two distinct non-cut points map to
`0` and `1`. -/
private lemma orient_unitInterval_homeo {X : Type u} [TopologicalSpace X] {C : Set X}
    (e : C ≃ₜ unitInterval) {p q : C} (hpq : p ≠ q)
    (hp_nc : IsPreconnected (({p} : Set C)ᶜ)) (hq_nc : IsPreconnected (({q} : Set C)ᶜ)) :
    ∃ e' : C ≃ₜ Icc (0 : ℝ) 1, (e' p).val = 0 ∧ (e' q).val = 1 := by
  have hmap_end : ∀ {r : C}, IsPreconnected (({r} : Set C)ᶜ) →
      (e r).val = 0 ∨ (e r).val = 1 := by
    intro r hpc
    by_contra hnot; push Not at hnot
    have himg : e '' (({r} : Set C)ᶜ) = ({e r} : Set unitInterval)ᶜ := by
      ext t; constructor
      · rintro ⟨w, hwr, rfl⟩ heq; exact hwr (e.injective heq)
      · intro ht
        exact ⟨e.symm t, fun heq ↦ ht (by
          have : t = e r := by rw [← e.apply_symm_apply t, heq]
          exact this), e.apply_symm_apply t⟩
    exact not_isPreconnected_compl_unitInterval_interior hnot.1 hnot.2
      (himg ▸ hpc.image e e.continuous.continuousOn)
  let revI : unitInterval ≃ₜ unitInterval :=
    { toFun := fun t ↦ ⟨1 - t.val, by linarith [t.property.2], by linarith [t.property.1]⟩
      invFun := fun t ↦ ⟨1 - t.val, by linarith [t.property.2], by linarith [t.property.1]⟩
      left_inv := fun t ↦ Subtype.ext (by ring)
      right_inv := fun t ↦ Subtype.ext (by ring)
      continuous_toFun := (continuous_const.sub continuous_subtypeVal).subtype_mk _
      continuous_invFun := (continuous_const.sub continuous_subtypeVal).subtype_mk _ }
  rcases hmap_end hp_nc with hp0 | hp1
  · rcases hmap_end hq_nc with hq0 | hq1
    · exact absurd (e.injective (Subtype.ext (hp0.trans hq0.symm))) hpq
    · exact ⟨e, hp0, hq1⟩
  · rcases hmap_end hq_nc with hq0 | hq1
    · exact ⟨e.trans revI, by change 1 - (e p).val = 0; linarith,
        by change 1 - (e q).val = 1; linarith⟩
    · exact absurd (e.injective (Subtype.ext (hp1.trans hq1.symm))) hpq

/-- **Moore's circle characterisation:** every nontrivial compact connected separable Hausdorff
space disconnected by every pair of distinct points is homeomorphic to `Circle`. -/
theorem nonempty_homeomorph_circle_of_compact_connected_separable_t2_everyPairDisconnects
    {X : Type u} [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [SeparableSpace X]
    [T2Space X] (hne : ¬Subsingleton X)
    (h : ∀ a b : X, a ≠ b → ¬IsPreconnected (({a, b} : Set X)ᶜ)) :
    Nonempty (X ≃ₜ Circle) := by
  rw [not_subsingleton_iff_nontrivial] at hne
  obtain ⟨a, b, hab⟩ := hne
  have hnc : ∀ p : X, IsPreconnected (({p} : Set X)ᶜ) := no_cutPoint_of_everyPairDisconnects h
  obtain ⟨U, V, hUo, hVo, hUne, hVne, hdisj, hpart⟩ :=
    exists_separation_of_not_isPreconnected (isClosed_singleton.union isClosed_singleton)
      (h a b hab)
  have hpart' : V ∪ U = ({a, b} : Set X)ᶜ := union_comm U V ▸ hpart
  have haU : a ∉ U := fun ha ↦ by
    have : a ∈ U ∪ V := Or.inl ha; rw [hpart] at this; exact this (Or.inl rfl)
  have hbU : b ∉ U := fun hb ↦ by
    have : b ∈ U ∪ V := Or.inl hb; rw [hpart] at this; exact this (Or.inr rfl)
  have haV : a ∉ V := fun ha ↦ by
    have : a ∈ U ∪ V := Or.inr ha; rw [hpart] at this; exact this (Or.inl rfl)
  have hbV : b ∉ V := fun hb ↦ by
    have : b ∈ U ∪ V := Or.inr hb; rw [hpart] at this; exact this (Or.inr rfl)
  let A : Set X := U ∪ {a, b}
  let B : Set X := V ∪ {a, b}
  have hside_props : ∀ (W₁ W₂ : Set X), IsOpen W₁ → IsOpen W₂ → W₁.Nonempty →
      Disjoint W₁ W₂ → W₁ ∪ W₂ = ({a, b} : Set X)ᶜ → a ∉ W₂ → b ∉ W₂ →
      IsClosed (W₁ ∪ {a, b}) ∧ IsPreconnected (W₁ ∪ {a, b}) ∧
      IsPreconnected (W₁ ∪ {a}) ∧ IsPreconnected (W₁ ∪ {b}) := by
    intro W₁ W₂ hW₁o hW₂o ⟨w, hw₁⟩ hWd hWp ha2 hb2
    have hcl : IsClosed (W₁ ∪ {a, b}) := isOpen_compl_iff.1 (by
      have heq : (W₁ ∪ {a, b})ᶜ = W₂ := by
        ext z; constructor
        · intro hz
          have hzab : z ∈ ({a, b} : Set X)ᶜ := fun hm ↦ hz (Or.inr hm)
          rw [← hWp] at hzab; exact hzab.resolve_left fun hz1 ↦ hz (Or.inl hz1)
        · rintro hz2 (hz1 | hza | hzb)
          · exact Set.disjoint_left.1 hWd hz1 hz2
          · exact ha2 (hza ▸ hz2)
          · exact hb2 (hzb ▸ hz2)
      exact heq ▸ hW₂o)
    have hWa := isPreconnected_side_union_singleton hnc hab hW₁o hW₂o hWd hWp
    have hWb := isPreconnected_side_union_singleton hnc hab.symm hW₁o hW₂o hWd
      (by rw [pair_comm]; exact hWp)
    have hun : (W₁ ∪ {a}) ∪ (W₁ ∪ {b}) = W₁ ∪ {a, b} := by ext z; simp; tauto
    exact ⟨hcl, hun ▸ hWa.union w (Or.inl hw₁) (Or.inl hw₁) hWb, hWa, hWb⟩
  obtain ⟨hAcl, hApc, hUa, hUb⟩ := hside_props U V hUo hVo hUne hdisj hpart haV hbV
  obtain ⟨hBcl, hBpc, hVa, hVb⟩ := hside_props V U hVo hUo hVne hdisj.symm hpart' haU hbU
  have : CompactSpace A := isCompact_iff_compactSpace.1 hAcl.isCompact
  have : CompactSpace B := isCompact_iff_compactSpace.1 hBcl.isCompact
  have : PreconnectedSpace A := isPreconnected_iff_preconnectedSpace.1 hApc
  have : PreconnectedSpace B := isPreconnected_iff_preconnectedSpace.1 hBpc
  have : SeparableSpace A := separableSpace_open_union_pair hUo a b
  have : SeparableSpace B := separableSpace_open_union_pair hVo a b
  have haA : a ∈ A := Or.inr (Or.inl rfl)
  have hbA : b ∈ A := Or.inr (Or.inr rfl)
  have haB : a ∈ B := Or.inr (Or.inl rfl)
  have hbB : b ∈ B := Or.inr (Or.inr rfl)
  have hA_ns : ¬Subsingleton A := fun hss ↦ hab (congrArg Subtype.val (hss.elim ⟨a, haA⟩ ⟨b, hbA⟩))
  have hB_ns : ¬Subsingleton B := fun hss ↦ hab (congrArg Subtype.val (hss.elim ⟨a, haB⟩ ⟨b, hbB⟩))
  obtain ⟨eA₀⟩ :=
    nonempty_homeomorph_unitInterval_of_compact_connected_separable_t2_atMostTwoNonCutPoints hA_ns
      ⟨⟨a, haA⟩, ⟨b, hbA⟩, fun x hxa hxb ↦ cut_of_side_of_everyPairDisconnects h hab hdisj hpart x
        (fun h1 ↦ hxa (Subtype.ext h1)) (fun h1 ↦ hxb (Subtype.ext h1))⟩
  obtain ⟨eB₀⟩ :=
    nonempty_homeomorph_unitInterval_of_compact_connected_separable_t2_atMostTwoNonCutPoints hB_ns
      ⟨⟨a, haB⟩, ⟨b, hbB⟩, fun x hxa hxb ↦ cut_of_side_of_everyPairDisconnects h hab hdisj.symm
        hpart' x (fun h1 ↦ hxa (Subtype.ext h1)) (fun h1 ↦ hxb (Subtype.ext h1))⟩
  have hnc_end : ∀ {W : Set X} {p q : X} (hp : p ∈ W ∪ {a, b}) (hq : q ∈ W ∪ {a, b})
      (hpW : p ∉ W) (hpq : p ≠ q) (hEq : (W ∪ {a, b}) \ {p} = W ∪ {q})
      (hWq : IsPreconnected (W ∪ {q})),
      IsPreconnected (({⟨p, hp⟩} : Set (W ∪ {a, b} : Set X))ᶜ) := by
    intro W p q hp hq hpW hpq hEq hWq
    refine isPreconnected_of_image_subtypeVal ?_
    have himg : Subtype.val '' (({⟨p, hp⟩} : Set (W ∪ {a, b} : Set X))ᶜ) = W ∪ {q} := by
      rw [← hEq]
      ext z; constructor
      · rintro ⟨⟨z, hz⟩, hzp, rfl⟩; exact ⟨hz, fun h1 ↦ hzp (Subtype.ext h1)⟩
      · rintro ⟨hz, hzp⟩; exact ⟨⟨z, hz⟩, fun h1 ↦ hzp (congrArg Subtype.val h1), rfl⟩
    rw [himg]; exact hWq
  have hDiff_a : ∀ {W : Set X}, a ∉ W → (W ∪ {a, b}) \ {a} = W ∪ {b} := fun {W} haW ↦ by
    ext z; constructor
    · rintro ⟨hzW | hza | hzb, hne⟩
      · exact Or.inl hzW
      · exact absurd hza hne
      · exact Or.inr hzb
    · rintro (hzW | hzb)
      · exact ⟨Or.inl hzW, fun hza ↦ haW (hza ▸ hzW)⟩
      · exact ⟨Or.inr (Or.inr hzb), fun hza ↦ hab (hza.symm.trans hzb)⟩
  have hDiff_b : ∀ {W : Set X}, b ∉ W → (W ∪ {a, b}) \ {b} = W ∪ {a} := fun {W} hbW ↦ by
    ext z; constructor
    · rintro ⟨hzW | hza | hzb, hne⟩
      · exact Or.inl hzW
      · exact Or.inr hza
      · exact absurd hzb hne
    · rintro (hzW | hza)
      · exact ⟨Or.inl hzW, fun hzb ↦ hbW (hzb ▸ hzW)⟩
      · exact ⟨Or.inr (Or.inl hza), fun hzb ↦ hab (hza.symm.trans hzb)⟩
  obtain ⟨eA, heAa, heAb⟩ := orient_unitInterval_homeo eA₀
    (p := ⟨a, haA⟩) (q := ⟨b, hbA⟩) (fun h1 ↦ hab (congrArg Subtype.val h1))
    (hnc_end haA hbA haU hab (hDiff_a haU) hUb) (hnc_end hbA haA hbU hab.symm (hDiff_b hbU) hUa)
  obtain ⟨eB, heBb, heBa⟩ := orient_unitInterval_homeo eB₀
    (p := ⟨b, hbB⟩) (q := ⟨a, haB⟩) (fun h1 ↦ hab (congrArg Subtype.val h1).symm)
    (hnc_end hbB haB hbV hab.symm (hDiff_b hbV) hVa) (hnc_end haB hbB haV hab (hDiff_a haV) hVb)
  have hcovAB : A ∪ B = univ := by
    ext z; simp only [A, B, mem_union, mem_univ, iff_true]
    by_cases hzab : z ∈ ({a, b} : Set X)
    · exact Or.inl (Or.inr hzab)
    · have hzUV : z ∈ U ∪ V := by rw [hpart]; exact hzab
      rcases hzUV with hzU | hzV
      · exact Or.inl (Or.inl hzU)
      · exact Or.inr (Or.inl hzV)
  have hinterAB : A ∩ B = {a, b} := by
    ext z; constructor
    · rintro ⟨hzU | hzab, hzV | hzab'⟩
      · exact absurd hzV (Set.disjoint_left.1 hdisj hzU)
      · exact hzab'
      · exact hzab
      · exact hzab
    · intro hzab; exact ⟨Or.inr hzab, Or.inr hzab⟩
  exact homeomorphCircleOfTwoArcs hAcl hBcl hcovAB haA hbA haB hbB hinterAB eA eB
    heAa heAb heBa heBb

end MooreCircle

end TopologyByExample.Characterisations
