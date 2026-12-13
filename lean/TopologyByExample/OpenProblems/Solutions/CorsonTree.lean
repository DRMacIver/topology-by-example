/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
public import TopologyByExample.Spaces.CompactHausdorffBatch6CorEb
import all TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
import all TopologyByExample.Spaces.CompactHausdorffBatch6CorEb
import all TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
import Mathlib.Topology.EMetricSpace.Paracompact
import TopologyByExample.Theorems.CountableChainCondition

/-!
# Filling the edges of the Corson tree compactum

Interpolate between the strict and weak principal initial segments at each node.
Use the binary stationary-set tree underlying the first-countable example in
`CompactHausdorffBatch6CorEb`. The vertices are all downward closed chains.
They contain the original path space as a closed retract with isolated complement.
Away from the vertices the space is a disjoint sum of open intervals.

The chain and cylinder lemmas adapt those of `CompactHausdorffCorsonNonEberlein`.
The continuation argument adapts the cone construction in `CompactHausdorffBatch6CorEb`.

This file was written by Codex (OpenAI's AI model), adapting work by Gemini
(Google's AI model), under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter
open scoped TopologyByExample

namespace TopologyByExample.OpenProblems.Solutions.CorsonTree

open FirstCountableCorsonNonEberlein hiding Space strictPrincipal strictPrincipal_apply root
  exists_cyl_subset cyl

/-- The predicate defining downward-closed chains in `T` as indicator functions `T → Bool`. -/
def IsChainDown (f : T → Bool) : Prop :=
  (∀ s t, f s = true → f t = true → s ≤ t ∨ t ≤ s) ∧
    (∀ s t, f t = true → s ≤ t → f s = true)

/-- The set of downward-closed chains is closed in the Cantor cube `T → Bool`. -/
theorem isClosed_isChainDown : IsClosed { f : T → Bool | IsChainDown f } := by
  have heq : { f : T → Bool | IsChainDown f } =
      (⋂ s : T, ⋂ t : T, { f : T → Bool | f s = true → f t = true → s ≤ t ∨ t ≤ s }) ∩
      (⋂ s : T, ⋂ t : T, { f : T → Bool | f t = true → s ≤ t → f s = true }) := by
    ext f
    simp [IsChainDown]
  rw [heq]
  refine (isClosed_iInter fun s ↦ isClosed_iInter fun t ↦ ?_).inter
    (isClosed_iInter fun s ↦ isClosed_iInter fun t ↦ ?_)
  · by_cases h : s ≤ t ∨ t ≤ s
    · have hset : { f : T → Bool | f s = true → f t = true → s ≤ t ∨ t ≤ s } = Set.univ := by
        ext f
        simp [h]
      rw [hset]
      exact isClosed_univ
    · have hset : { f : T → Bool | f s = true → f t = true → s ≤ t ∨ t ≤ s } =
          ({ f : T → Bool | f s = true } ∩ { f : T → Bool | f t = true })ᶜ := by
        ext f
        cases hfs : f s <;> cases hft : f t <;> simp [h, hfs, hft]
      rw [hset]
      have ho1 : IsOpen { f : T → Bool | f s = true } :=
        show IsOpen ((fun f : T → Bool ↦ f s) ⁻¹' {true}) from
          (isOpen_discrete ({true} : Set Bool)).preimage (continuous_apply s)
      have ho2 : IsOpen { f : T → Bool | f t = true } :=
        show IsOpen ((fun f : T → Bool ↦ f t) ⁻¹' {true}) from
          (isOpen_discrete ({true} : Set Bool)).preimage (continuous_apply t)
      exact (ho1.inter ho2).isClosed_compl
  · by_cases h : s ≤ t
    · have hset : { f : T → Bool | f t = true → s ≤ t → f s = true } =
          ({ f : T → Bool | f t = true } ∩ { f : T → Bool | f s = false })ᶜ := by
        ext f
        cases hfs : f s <;> cases hft : f t <;> simp [h, hfs, hft]
      rw [hset]
      have ho1 : IsOpen { f : T → Bool | f t = true } :=
        show IsOpen ((fun f : T → Bool ↦ f t) ⁻¹' {true}) from
          (isOpen_discrete ({true} : Set Bool)).preimage (continuous_apply t)
      have ho2 : IsOpen { f : T → Bool | f s = false } :=
        show IsOpen ((fun f : T → Bool ↦ f s) ⁻¹' {false}) from
          (isOpen_discrete ({false} : Set Bool)).preimage (continuous_apply s)
      exact (ho1.inter ho2).isClosed_compl
    · have hset : { f : T → Bool | f t = true → s ≤ t → f s = true } = Set.univ := by
        ext f
        simp [h]
      rw [hset]
      exact isClosed_univ

/-- Todorčević's Corson non-Eberlein compactum `Space : Type`: the closed subspace of `T → Bool`
consisting of all downward-closed chains in `T`. -/
abbrev Space : Type :=
  { f : T → Bool // IsChainDown f }

/-- The principal downward-closed chain `{ s : T | s ≤ t }` in `Space`. -/
def principal (t : T) : Space := by
  classical
  exact ⟨fun s ↦ decide (s ≤ t),
    fun s₁ s₂ h₁ h₂ ↦ tree_comparable (of_decide_eq_true h₁) (of_decide_eq_true h₂),
    fun s₁ s₂ h₂ h₁₂ ↦ decide_eq_true (h₁₂.trans (of_decide_eq_true h₂))⟩

/-- The strict principal downward-closed chain `{ s : T | s ≤ t ∧ s ≠ t }` in `Space`. -/
def strictPrincipal (t : T) : Space := by
  classical
  exact ⟨fun s ↦ decide (s ≤ t ∧ s ≠ t),
    fun s₁ s₂ h₁ h₂ ↦ tree_comparable (of_decide_eq_true h₁).1 (of_decide_eq_true h₂).1,
    fun s₁ s₂ h₂ h₁₂ ↦ decide_eq_true ⟨h₁₂.trans (of_decide_eq_true h₂).1, fun heq ↦
      (of_decide_eq_true h₂).2 (le_antisymm (of_decide_eq_true h₂).1 (heq ▸ h₁₂))⟩⟩

/-- Evaluating `principal t` at `s`. -/
theorem principal_apply (t s : T) : (principal t).val s = true ↔ s ≤ t := by
  classical
  simp [principal]

/-- Evaluating `strictPrincipal t` at `s`. -/
theorem strictPrincipal_apply (t s : T) : (strictPrincipal t).val s = true ↔ s ≤ t ∧ s ≠ t := by
  classical
  simp [strictPrincipal]

/-- `principal t` and `strictPrincipal t` agree at every coordinate `u ≠ t`. -/
theorem principal_eq_strictPrincipal_of_ne {t u : T} (hu : u ≠ t) :
    (principal t).val u = (strictPrincipal t).val u := by
  cases h1 : (principal t).val u <;> cases h2 : (strictPrincipal t).val u
  · rfl
  · exact False.elim (Bool.false_ne_true (h1.symm.trans
      ((principal_apply t u).2 ((strictPrincipal_apply t u).1 h2).1)))
  · exact False.elim (Bool.false_ne_true (h2.symm.trans
      ((strictPrincipal_apply t u).2 ⟨(principal_apply t u).1 h1, hu⟩)))
  · rfl

/-- Basic cylinder neighbourhood in `Space` determined by a finite set of coordinates `S`. -/
private def cyl (x : Space) (S : Finset T) : Set Space :=
  { y : Space | ∀ t ∈ S, y.val t = x.val t }

private theorem isOpen_cyl (x : Space) (S : Finset T) : IsOpen (cyl x S) := by
  have heq : cyl x S = ⋂ t ∈ S, { y : Space | y.val t = x.val t } := by
    ext y
    simp [cyl]
  rw [heq]
  refine isOpen_biInter_finset fun t _ ↦ ?_
  have heval : Continuous (fun y : Space ↦ y.val t) :=
    (continuous_apply t).comp continuous_subtypeVal
  exact show IsOpen ((fun y : Space ↦ y.val t) ⁻¹' {x.val t}) from
    (isOpen_discrete ({x.val t} : Set Bool)).preimage heval

private theorem exists_cyl_subset {U : Set Space} (hUo : IsOpen U) {x : Space} (hxU : x ∈ U) :
    ∃ S : Finset T, cyl x S ⊆ U := by
  rw [isOpen_induced_iff] at hUo
  obtain ⟨W, hWo, rfl⟩ := hUo
  obtain ⟨S, u, hu, hSu⟩ := isOpen_pi_iff.1 hWo x.val hxU
  refine ⟨S, fun y hy ↦ hSu fun t ht ↦ ?_⟩
  change y.val t ∈ u t
  rw [hy t ht]
  exact (hu t ht).2

instance : CompactSpace Space :=
  isCompact_iff_compactSpace.mp isClosed_isChainDown.isCompact

private abbrev P := FirstCountableCorsonNonEberlein.Space

private def path (x : P) : Space := ⟨x.val, x.property.1, x.property.2.1⟩

private theorem path_emb : IsClosedEmbedding path :=
  (continuous_subtypeVal.subtype_mk _).isClosedEmbedding
    fun _ _ h ↦ Subtype.ext (congrArg (Subtype.val : Space → _) h)

private theorem exists_min_le {t : T} {D : Set T} (hp : ∀ u ∈ D, u ≤ t) (hn : D.Nonempty) :
    ∃ m ∈ D, ∀ u ∈ D, m ≤ u := by
  let C := {v : {u : T // u ≤ t} | v.val ∈ D}
  obtain ⟨a, ha⟩ := hn
  have hc : C.Nonempty := ⟨⟨a, hp a ha⟩, ha⟩
  let m := (wellFounded_lt_Iic t).min C hc
  refine ⟨m.val, (wellFounded_lt_Iic t).min_mem C hc, fun u hu ↦ ?_⟩
  rcases tree_comparable m.property (hp u hu) with h | h
  · exact h
  exact le_of_eq (by
    by_contra he
    exact (wellFounded_lt_Iic t).not_lt_min C
      (show (⟨u, hp u hu⟩ : {u : T // u ≤ t}) ∈ C from hu) (lt_of_le_of_ne h (Ne.symm he)))

private abbrev base := FirstCountableCorsonNonEberlein.root

private def blank : Space := ⟨fun _ ↦ false, by simp [IsChainDown]⟩

private theorem blank_eq {b : Space} (hb : b.val base ≠ true) : b = blank := by
  ext t
  exact Bool.eq_false_iff.mpr fun h ↦ hb (b.property.2 _ _ h (root_le t))

private theorem top_eq {b : Space} {t : T} (h : b.val t = true)
    (hl : b.val (leftChild t) ≠ true) (hr : b.val (rightChild t) ≠ true) :
    b = principal t := by
  ext u
  by_cases hu : u ≤ t
  · rw [b.property.2 _ _ h hu, (principal_apply _ _).mpr hu]
  rw [Bool.eq_false_iff.mpr (mt (principal_apply _ _).mp hu)]
  apply Bool.eq_false_iff.mpr
  intro hh
  have htu := (b.property.1 u t hh h).resolve_left hu
  exact (lt_imp_left_or_right_le (lt_of_le_not_ge htu hu)).elim
    (fun hle ↦ hl (b.property.2 _ _ hh hle)) (fun hle ↦ hr (b.property.2 _ _ hh hle))

private theorem v_cases (b : Space) :
    b = blank ∨ (∃ t, b = principal t) ∨ ∃ p : P, b = path p := by
  by_cases he : b.val base = true
  · by_cases h : ∀ t, b.val t = true →
        b.val (leftChild t) = true ∨ b.val (rightChild t) = true
    · exact .inr (.inr ⟨⟨b.val, b.property.1, b.property.2, he, h⟩, rfl⟩)
    push Not at h
    obtain ⟨t, ht, hl, hr⟩ := h
    exact .inr (.inl ⟨t, top_eq ht hl hr⟩)
  exact .inl (blank_eq he)

private theorem isolated {b : Space} (hb : b ∉ range path) : IsOpen ({b} : Set Space) := by
  classical
  rcases v_cases b with rfl | ⟨t, rfl⟩ | ⟨p, rfl⟩
  · have he : {blank} = cyl blank {base} := by
      ext x
      exact ⟨fun h ↦ by rw [mem_singleton_iff.mp h]; exact fun _ _ ↦ rfl,
        fun h ↦ blank_eq (Bool.eq_false_iff.mp (h base (by simp)))⟩
    rw [he]
    exact isOpen_cyl _ _
  · have he : {principal t} = cyl (principal t) {t, leftChild t, rightChild t} := by
      ext x
      refine ⟨fun h ↦ by rw [mem_singleton_iff.mp h]; exact fun _ _ ↦ rfl, fun h ↦ ?_⟩
      apply top_eq
      · rw [h t (by simp), principal_apply]
      · rw [h _ (by simp), ne_eq, principal_apply]; exact (lt_leftChild t).not_ge
      · rw [h _ (by simp), ne_eq, principal_apply]; exact (lt_rightChild t).not_ge
    rw [he]
    exact isOpen_cyl _ _
  · exact (hb (mem_range_self p)).elim

private theorem continuation (t : T) :
    ∃ p : P, p.val t = true ∧ ∀ u, p.val u = true → u ≤ t ∨
      (t.val.1 = u.val.1 ∧ t.val.2 <+: u.val.2) := by
  classical
  let extN : ℕ → T := fun n ↦ ⟨(t.val.1, t.val.2 ++ List.replicate n false), t.property⟩
  have hextN_mono : Monotone extN := by
    intro m n hmn
    refine Or.inl ⟨rfl, ?_⟩
    refine ⟨List.replicate (n - m) false, ?_⟩
    rw [List.append_assoc, ← List.replicate_add, Nat.add_sub_of_le hmn]
  let f : T → Bool := fun u ↦ decide (∃ n : ℕ, u ≤ extN n)
  have hf_path : IsPath f := by
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro u₁ u₂ h1 h2
      obtain ⟨n₁, hn1⟩ := of_decide_eq_true h1
      obtain ⟨n₂, hn2⟩ := of_decide_eq_true h2
      exact tree_comparable (hn1.trans (hextN_mono (le_max_left n₁ n₂)))
        (hn2.trans (hextN_mono (le_max_right n₁ n₂)))
    · intro u₁ u₂ h2 h12
      obtain ⟨n, hn⟩ := of_decide_eq_true h2
      exact decide_eq_true ⟨n, h12.trans hn⟩
    · exact decide_eq_true ⟨0, root_le _⟩
    · intro u hu
      obtain ⟨n, hn⟩ := of_decide_eq_true hu
      have hlt : u < extN (n + 1) := lt_of_le_of_lt hn (by
        refine lt_of_le_of_ne (hextN_mono (Nat.le_succ n)) fun heq ↦ ?_
        have := congrArg (fun x : T ↦ x.val.2.length) heq
        simp [extN] at this)
      rcases lt_imp_left_or_right_le hlt with hL | hR
      · exact Or.inl (decide_eq_true ⟨n + 1, hL⟩)
      · exact Or.inr (decide_eq_true ⟨n + 1, hR⟩)
  have h0 : extN 0 = t := Subtype.ext (Prod.ext rfl (by simp [extN]))
  refine ⟨⟨f, hf_path⟩, decide_eq_true ⟨0, h0.ge⟩, fun u hu ↦ ?_⟩
  obtain ⟨n, hn⟩ := of_decide_eq_true hu
  have ht : t ≤ extN n := h0 ▸ hextN_mono (Nat.zero_le n)
  rcases tree_comparable hn ht with h | h
  · exact Or.inl h
  right
  rcases h with h | h
  · exact h
  exact (h.2.1 (Subset.antisymm h.1.1 (by
    rcases hn with hh | hh
    · exact hh.1.subset
    · exact hh.1.1))).elim

private theorem retract_exists :
    ∃ r : Space → P, Continuous r ∧ ∀ p : P, r (path p) = p := by
  classical
  let F := fun u : T ↦ insert blank
    (principal '' {t | t.val.1 = u.val.1 ∧ t.val.2 <+: u.val.2})
  have hF (u : T) : (F u).Finite := by
    apply Finite.insert
    apply Finite.image
    let g : ℕ → T := fun n ↦ ⟨(u.val.1, u.val.2.take n), u.property⟩
    apply ((finite_Iic u.val.2.length).image g).subset
    rintro t ⟨hs, hp⟩
    exact ⟨t.val.2.length, hp.length_le, Subtype.ext
      (Prod.ext hs.symm (List.prefix_iff_eq_take.mp hp).symm)⟩
  have hne (p : P) (u : T) : path p ∉ F u := by
    rintro (he | ⟨t, _, he⟩)
    · have h := congrArg (fun b : Space ↦ b.val base) he
      exact Bool.false_ne_true (h.symm.trans p.property.2.2.1)
    · have hh (s : T) : p.val s = true ↔ s ≤ t := by
        change (path p).val s = true ↔ _
        rw [← he, principal_apply]
      exact (p.property.2.2.2 t ((hh _).mpr le_rfl)).elim
        (fun h ↦ (lt_leftChild t).not_ge ((hh _).mp h))
        (fun h ↦ (lt_rightChild t).not_ge ((hh _).mp h))
  have h (b : Space) : ∃ p : P, ∀ u, b ∉ F u → p.val u = b.val u := by
    rcases v_cases b with rfl | ⟨t, rfl⟩ | ⟨p, rfl⟩
    · exact ⟨nonempty.some, fun _ hn ↦ (hn (Or.inl rfl)).elim⟩
    · obtain ⟨p, hp, he⟩ := continuation t
      refine ⟨p, fun u hu ↦ ?_⟩
      by_cases hle : u ≤ t
      · rw [p.property.2.1 u t hp hle, (principal_apply _ _).mpr hle]
      rw [Bool.eq_false_iff.mpr (mt (principal_apply _ _).mp hle)]
      exact Bool.eq_false_iff.mpr fun hh ↦ hu (.inr ⟨t, (he u hh).resolve_left hle, rfl⟩)
    · exact ⟨p, fun _ _ ↦ rfl⟩
  choose r hr using h
  refine ⟨r, continuous_iff_continuousAt.mpr fun b ↦ ?_, fun p ↦
    Subtype.ext (funext fun u ↦ hr _ _ (hne p u))⟩
  by_cases hb : b ∈ range path
  · obtain ⟨p, rfl⟩ := hb
    apply (IsInducing.subtypeVal (t := {f | IsPath f})).continuousAt_iff.mpr
    apply continuousAt_pi.mpr
    intro u
    have hc : Continuous (fun b : Space ↦ b.val u) :=
      (continuous_apply u).comp continuous_subtypeVal
    refine hc.continuousAt.congr ?_
    filter_upwards [(hF u).isClosed.isOpen_compl.mem_nhds (hne p u)] with x hx
    exact (hr x u hx).symm
  · apply tendsto_nhds_of_eventually_eq
    filter_upwards [(isolated hb).mem_nhds (mem_singleton b)] with y hy
    rw [mem_singleton_iff.mp hy]

private theorem vertices_paracompact : HereditarilyParacompactSpace Space := by
  classical
  obtain ⟨r, hr, he⟩ := retract_exists
  apply TodorcevicCorsonCompactHereditary.hereditarilyParacompact_of_open_paracompact
  intro S hs
  constructor
  intro A U ho hc
  let D := path ⁻¹' S
  have hd : IsOpen D := hs.preimage path_emb.continuous
  have : ParacompactSpace D := hereditarilyParacompactSpace.out D
  let g : D → S := fun p ↦ ⟨path p.val, p.property⟩
  have hg : Continuous g := (path_emb.continuous.comp continuous_subtypeVal).subtype_mk _
  obtain ⟨V, hvo, hvc, hvl, hvu⟩ := precise_refinement (fun a ↦ g ⁻¹' U a)
    (fun a ↦ (ho a).preimage hg) (by rw [← preimage_iUnion, hc, preimage_univ])
  let f : S → P := r ∘ Subtype.val
  have hf : Continuous f := hr.comp continuous_subtypeVal
  let B := fun a ↦ U a ∩ f ⁻¹' (Subtype.val '' V a)
  have hbo (a) : IsOpen (B a) :=
    (ho a).inter ((hd.isOpenMap_subtypeVal _ (hvo a)).preimage hf)
  have hbc (x : S) (hx : x.val ∈ range path) : x ∈ ⋃ a, B a := by
    obtain ⟨p, hp⟩ := hx
    let b : D := ⟨p, show path p ∈ S from hp.symm ▸ x.property⟩
    obtain ⟨a, ha⟩ := mem_iUnion.mp (show b ∈ ⋃ a, V a by rw [hvc]; exact mem_univ _)
    have hgb : g b = x := Subtype.ext hp
    exact mem_iUnion.mpr ⟨a, hgb ▸ (show g b ∈ U a from hvu a ha),
      b, ha, (show p = r x.val by rw [← hp, he])⟩
  have hdis (x : S) (hx : x.val ∉ range path) : IsOpen ({x} : Set S) := by
    have h : {x} = (Subtype.val : S → Space) ⁻¹' {x.val} := by
      ext y
      exact Subtype.val_injective.eq_iff.symm
    rw [h]
    exact (isolated hx).preimage continuous_subtypeVal
  choose a ha using fun x : S ↦ mem_iUnion.mp (show x ∈ ⋃ a, U a by rw [hc]; exact mem_univ _)
  let E := fun i ↦ {x | x ∉ ⋃ a, B a ∧ a x = i}
  have heo (i) : IsOpen (E i) := isOpen_iff_mem_nhds.mpr fun x hx ↦
    mem_of_superset ((hdis x (mt (hbc x) hx.1)).mem_nhds (mem_singleton x))
      (singleton_subset_iff.mpr hx)
  refine ⟨A, fun i ↦ B i ∪ E i, fun i ↦ (hbo i).union (heo i), ?_, ?_, fun i ↦
    ⟨i, union_subset inter_subset_left fun x hx ↦ hx.2 ▸ ha x⟩⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ ⋃ a, B a
    · obtain ⟨i, hi⟩ := mem_iUnion.mp hx
      exact mem_iUnion.mpr ⟨i, Or.inl hi⟩
    exact mem_iUnion.mpr ⟨a x, Or.inr ⟨hx, rfl⟩⟩
  intro x
  by_cases hx : f x ∈ D
  · obtain ⟨s, hs', hfin⟩ := hvl ⟨f x, hx⟩
    obtain ⟨L, hLs, hLo, hb⟩ := mem_nhds_iff.mp hs'
    have hL := (hd.isOpenMap_subtypeVal L hLo).mem_nhds (mem_image_of_mem _ hb)
    have hE : ∃ N ∈ 𝓝 x, ∀ y ∈ N, ∀ i, y ∈ E i → i = a x := by
      by_cases h : x.val ∈ range path
      · exact ⟨_, (isOpen_iUnion hbo).mem_nhds (hbc x h),
          fun _ hy _ hi ↦ (hi.1 hy).elim⟩
      exact ⟨{x}, (hdis x h).mem_nhds rfl, by rintro _ rfl i hi; exact hi.2.symm⟩
    obtain ⟨N, hn, hn'⟩ := hE
    refine ⟨(f ⁻¹' (Subtype.val '' L)) ∩ N, inter_mem (hf.continuousAt hL) hn,
      (hfin.insert (a x)).subset ?_⟩
    rintro i ⟨y, hy, hl, hyN⟩
    rcases hy with ⟨_, b, hb, he⟩ | h
    · obtain ⟨c, hc, he'⟩ := hl
      exact .inr ⟨b, hb, hLs (Subtype.val_injective (he'.trans he.symm) ▸ hc)⟩
    exact .inl (hn' y hyN i h)
  · have hn : x.val ∉ range path := by
      rintro ⟨p, hp⟩
      apply hx
      change path (r x.val) ∈ S
      rw [← hp, he, hp]
      exact x.property
    refine ⟨{x}, (hdis x hn).mem_nhds rfl, (finite_singleton (a x)).subset ?_⟩
    rintro i ⟨y, hy, rfl⟩
    rcases hy with ⟨_, b, _, he⟩ | h
    · exact (hx (he ▸ b.property)).elim
    exact h.2.symm

/-- A chain with at most its last entry partially filled. -/
def valid (f : T → ℝ) : Prop :=
  (∀ s, f s ∈ Icc 0 1) ∧
  (∀ s t, f s = 0 ∨ f t = 0 ∨ s ≤ t ∨ t ≤ s) ∧
  (∀ s t, s < t → f t = 0 ∨ f s = 1)

/-- The compactum obtained by filling all the jumps. -/
abbrev Tree := {f : T → ℝ // valid f}

instance : CompactSpace Tree := by
  have hc : IsClosed {f | valid f} := by
    simp only [valid, ofPred_and, ofPred_forall, ofPred_or]
    refine (isClosed_iInter fun s ↦ isClosed_Icc.preimage (continuous_apply s)).inter
      ((isClosed_iInter fun s ↦ isClosed_iInter fun t ↦ ?_).inter
        (isClosed_iInter fun s ↦ isClosed_iInter fun t ↦ isClosed_iInter fun _ ↦ ?_))
    · exact (isClosed_eq (continuous_apply s) continuous_const).union
        ((isClosed_eq (continuous_apply t) continuous_const).union
          (isClosed_const.union isClosed_const))
    · exact (isClosed_eq (continuous_apply t) continuous_const).union
        (isClosed_eq (continuous_apply s) continuous_const)
  exact isCompact_iff_compactSpace.mp
    ((isCompact_univ_pi fun _ : T ↦ isCompact_Icc (a := (0 : ℝ)) (b := 1)).of_isClosed_subset
      hc fun _ h _ _ ↦ h.1 _)

/-- The identity embedding has countable supports. -/
theorem corson : CorsonCompactSpace Tree := by
  refine ⟨⟨inferInstance, inferInstance, T, Subtype.val, IsEmbedding.subtypeVal, ?_⟩⟩
  exact fun x ↦ chain_countable fun s hs t ht ↦
    ((x.property.2.1 s t).resolve_left hs).resolve_left ht

/-- The vertices are the original downward closed chains. -/
def vertex (b : Space) : Tree :=
  ⟨fun s ↦ if b.val s then 1 else 0, by
    refine ⟨fun s ↦ ?_, fun s t ↦ ?_, fun s t h ↦ ?_⟩
    · dsimp only; split <;> simp
    · by_cases hs : b.val s = true
      · by_cases ht : b.val t = true
        · exact Or.inr (Or.inr (b.property.1 s t hs ht))
        · simp [ht]
      · simp [hs]
    · by_cases ht : b.val t = true
      · simp [b.property.2 s t ht h.le]
      · simp [ht]⟩

theorem vertex_emb : IsClosedEmbedding vertex := by
  have hc : Continuous vertex := by
    refine Continuous.subtype_mk (continuous_pi fun t ↦ ?_) _
    exact (continuous_of_discreteTopology (f := fun b : Bool ↦ if b then (1 : ℝ) else 0)).comp
      ((continuous_apply t).comp continuous_subtypeVal)
  apply hc.isClosedEmbedding
  intro b c h
  apply Subtype.ext
  funext s
  have he := congrFun (congrArg Subtype.val h) s
  cases hb : b.val s <;> cases hc : c.val s <;> simp [vertex, hb, hc] at he ⊢

theorem not_eberlein : ¬ EberleinCompactSpace Tree := by
  intro h
  exact not_eberleinCompactSpace
    (CompactHausdorff.eberleinCompactSpace_of_isClosedEmbedding (vertex_emb.comp path_emb))

/-- The edge between the two principal chains at a node. -/
def edge (t : T) (r : Set.Icc (0 : ℝ) 1) : Tree := by
  classical
  refine ⟨fun s ↦ if s = t then r.val else (vertex (principal t)).val s, ?_⟩
  refine ⟨fun s ↦ ?_, fun s u ↦ ?_, fun s u h ↦ ?_⟩
  · dsimp only; split
    · exact r.property
    · exact (vertex (principal t)).property.1 s
  · by_cases hs : s ≤ t
    · by_cases hu : u ≤ t
      · exact Or.inr (Or.inr (tree_comparable hs hu))
      · simp [vertex, principal_apply, hu, ne_of_not_le hu]
    · simp [vertex, principal_apply, hs, ne_of_not_le hs]
  · by_cases hu : u ≤ t
    · have hs := h.trans_le hu
      simp [vertex, principal_apply, hs.le, hs.ne]
    · simp [vertex, principal_apply, hu, ne_of_not_le hu]

theorem edge_cont (t : T) : Continuous (edge t) := by
  refine Continuous.subtype_mk (continuous_pi fun s ↦ ?_) _
  by_cases h : s = t
  · simpa [h] using (continuous_subtypeVal : Continuous (@Subtype.val ℝ (· ∈ Icc 0 1)))
  · simp [h, continuous_const]

private abbrev I := Set.Icc (0 : ℝ) 1

private theorem edge_self (t : T) (r : I) : (edge t r).val t = r.val := by simp [edge]

private theorem edge_other {s t : T} (h : s ≠ t) (r : I) :
    (edge t r).val s = (vertex (principal t)).val s := by simp [edge, h]

private theorem edge_zero (t : T) : edge t 0 = vertex (strictPrincipal t) := by
  ext s
  by_cases h : s = t
  · subst s
    simp [edge_self, vertex, strictPrincipal_apply]
  · rw [edge_other h]
    simp [vertex, principal_eq_strictPrincipal_of_ne h]

private theorem edge_one (t : T) : edge t 1 = vertex (principal t) := by
  ext s
  by_cases h : s = t
  · subst s
    simp [edge_self, vertex, principal_apply]
  · exact edge_other h _

private def arc (t : T) : Set Tree := {x | x.val t ≠ 0 ∧ x.val t ≠ 1}

private theorem arc_open (t : T) : IsOpen (arc t) := by
  have hc : Continuous (fun x : Tree ↦ x.val t) :=
    (continuous_apply t).comp continuous_subtypeVal
  exact (isOpen_ne_fun hc continuous_const).inter (isOpen_ne_fun hc continuous_const)

private theorem on_arc {x : Tree} {t : T} (h : x ∈ arc t) :
    x = edge t ⟨x.val t, x.property.1 t⟩ := by
  ext s
  by_cases he : s = t
  · subst s
    rw [edge_self]
  rw [edge_other he]
  by_cases hs : s ≤ t
  · simp [vertex, principal_apply, hs, (x.property.2.2 s t (lt_of_le_of_ne hs he)).resolve_left h.1]
  · have hz : x.val s = 0 := by
      by_contra hn
      have hts := (((x.property.2.1 s t).resolve_left hn).resolve_left h.1).resolve_left hs
      exact h.2 ((x.property.2.2 t s (lt_of_le_of_ne hts (Ne.symm he))).resolve_left hn)
    simp [vertex, principal_apply, hs, hz]

private def roundVertex (x : Tree) : Space := by
  classical
  refine ⟨fun t ↦ decide (1/2 < x.val t), ?_, ?_⟩
  · intro s t hs ht
    simp only [decide_eq_true_eq] at hs ht
    exact ((x.property.2.1 s t).resolve_left (by linarith)).resolve_left (by linarith)
  · intro s t ht h
    rcases h.eq_or_lt with rfl | h
    · exact ht
    simp only [decide_eq_true_eq] at ht ⊢
    rw [(x.property.2.2 s t h).resolve_left (by linarith)]
    norm_num

private theorem cases_tree (x : Tree) :
    x = vertex (roundVertex x) ∨ ∃ t, x ∈ arc t := by
  by_cases h : ∃ t, x ∈ arc t
  · exact Or.inr h
  left
  ext t
  have ht : x.val t = 0 ∨ x.val t = 1 := by
    by_cases hz : x.val t = 0
    · exact Or.inl hz
    exact Or.inr (by_contra fun hn ↦ h ⟨t, hz, hn⟩)
  rcases ht with ht | ht <;> norm_num [vertex, roundVertex, ht]

private theorem principal_in {U : Set Space} (ho : IsOpen U)
    {b : Space} (hb : b ∈ U) (he : (⟨fun _ ↦ false, by simp [IsChainDown]⟩ : Space) ∉ U) :
    ∃ t, b.val t = true ∧ principal t ∈ U := by
  classical
  obtain ⟨S, hS⟩ := exists_cyl_subset ho hb
  let A := {t ∈ (S : Set T) | b.val t = true}
  have hne : A.Nonempty := by
    by_contra hn
    apply he
    apply hS
    intro t ht
    exact (Bool.eq_false_iff.mpr fun h ↦ hn ⟨t, ht, h⟩).symm
  obtain ⟨t, ht, hmax⟩ := ((S.finite_toSet).sep _).exists_maximal hne
  refine ⟨t, ht.2, hS ?_⟩
  intro u hu
  by_cases h : u ≤ t
  · rw [(principal_apply _ _).mpr h, b.property.2 _ _ ht.2 h]
  · have hb' : b.val u ≠ true := fun hh ↦
      h (hmax (show u ∈ A from ⟨hu, hh⟩) ((b.property.1 _ _ hh ht.2).resolve_left h))
    rw [Bool.eq_false_iff.mpr (mt (principal_apply _ _).mp h), Bool.eq_false_iff.mpr hb']

private def root : Space := ⟨fun _ ↦ false, by simp [IsChainDown]⟩

private theorem clopen_root {U : Set Tree} (ho : IsClopen U) (he : vertex root ∉ U) :
    U = ∅ := by
  have hzero (t : T) (r : I) (hr : edge t r ∈ U) : vertex (strictPrincipal t) ∈ U := by
    rw [← edge_zero]
    rcases isClopen_iff.mp (ho.preimage (edge_cont t)) with h | h
    · exact (notMem_empty r (h ▸ (show r ∈ edge t ⁻¹' U from hr))).elim
    exact show (0 : I) ∈ edge t ⁻¹' U from h.symm ▸ mem_univ _
  apply eq_empty_of_forall_notMem
  intro x hx
  have hv : ∃ b, vertex b ∈ U := by
    rcases cases_tree x with hh | ⟨t, ht⟩
    · exact ⟨_, hh ▸ hx⟩
    · exact ⟨_, hzero t _ ((on_arc ht) ▸ hx)⟩
  obtain ⟨b, hb⟩ := hv
  have hopen := ho.isOpen.preimage vertex_emb.continuous
  obtain ⟨t, _, ht⟩ := principal_in hopen (b := b) hb he
  obtain ⟨m, hm, hmin⟩ := exists_min_le
    (D := {s | s ≤ t ∧ vertex (principal s) ∈ U}) (fun _ h ↦ h.1) ⟨t, le_rfl, ht⟩
  obtain ⟨s, hs, hs'⟩ := principal_in hopen (b := strictPrincipal m)
    (hzero m 1 (by rw [edge_one]; exact hm.2)) he
  obtain ⟨hsm, hne⟩ := (strictPrincipal_apply m s).mp hs
  exact hne (le_antisymm hsm (hmin s ⟨hsm.trans hm.1, hs'⟩))

theorem connected : PreconnectedSpace Tree := by
  apply preconnectedSpace_iff_clopen.mpr
  intro U hU
  by_cases h : vertex root ∈ U
  · exact Or.inr (compl_empty_iff.mp (clopen_root hU.compl (not_not.mpr h)))
  exact Or.inl (clopen_root hU h)



private theorem round_eq (b : Space) : roundVertex (vertex b) = b := by
  ext s
  cases h : b.val s <;> norm_num [roundVertex, vertex, h]

private theorem round_cont (b : Space) : ContinuousAt roundVertex (vertex b) := by
  apply (IsInducing.subtypeVal (t := {f | IsChainDown f})).continuousAt_iff.mpr
  apply continuousAt_pi.mpr
  intro t
  have hc : Continuous (fun x : Tree ↦ x.val t) :=
    (continuous_apply t).comp continuous_subtypeVal
  change Tendsto (fun x : Tree ↦ (roundVertex x).val t) _ _
  simp only [Function.comp_apply, round_eq]
  apply tendsto_nhds_of_eventually_eq
  cases h : b.val t
  · filter_upwards [hc.continuousAt (gt_mem_nhds
      (show (vertex b).val t < 1/2 by norm_num [vertex, h]))] with x hx
    exact decide_eq_false (not_lt.mpr (le_of_lt hx))
  · filter_upwards [hc.continuousAt (lt_mem_nhds
      (show (vertex b).val t > 1/2 by norm_num [vertex, h]))] with x hx
    exact decide_eq_true hx

private theorem rounds {x : Tree} {t : T} (h : x ∈ arc t) :
    roundVertex x ∈ ({principal t, strictPrincipal t} : Set Space) := by
  rw [on_arc h]
  by_cases hr : 1/2 < x.val t
  · left
    ext s
    by_cases he : s = t
    · subst s
      exact (decide_eq_true
        (show 1/2 < (edge t ⟨x.val t, x.property.1 t⟩).val t by rwa [edge_self])).trans
        ((principal_apply t t).mpr le_rfl).symm
    cases hs : (principal t).val s <;> norm_num [roundVertex, edge_other he, vertex, hs]
  · right
    apply Subtype.ext
    funext s
    by_cases he : s = t
    · subst s
      exact (decide_eq_false
        (show ¬1/2 < (edge t ⟨x.val t, x.property.1 t⟩).val t by rwa [edge_self])).trans
        (Bool.eq_false_iff.mpr fun he ↦ ((strictPrincipal_apply _ _).mp he).2 rfl).symm
    rw [← principal_eq_strictPrincipal_of_ne he]
    cases hs : (principal t).val s <;> norm_num [roundVertex, edge_other he, vertex, hs]


variable {A : Type} {S : Set Tree}

private theorem vertex_refine (hS : IsOpen S) (U : A → Set S) (ho : ∀ a, IsOpen (U a))
    (hc : ⋃ a, U a = univ) :
    ∃ V : A → Set S, (∀ a, IsOpen (V a)) ∧ LocallyFinite V ∧ (∀ a, V a ⊆ U a) ∧
      ∀ x : S, x.val = vertex (roundVertex x.val) → x ∈ ⋃ a, V a := by
  let D := vertex ⁻¹' S
  let g : D → S := fun b ↦ ⟨vertex b.val, b.property⟩
  have hg : Continuous g := (vertex_emb.continuous.comp continuous_subtypeVal).subtype_mk _
  have : ParacompactSpace D := vertices_paracompact.out D
  obtain ⟨R, hro, hrc, hrl, hru⟩ := precise_refinement (fun a ↦ g ⁻¹' U a)
    (fun a ↦ (ho a).preimage hg) (by rw [← preimage_iUnion, hc, preimage_univ])
  let f : S → Space := roundVertex ∘ Subtype.val
  let V := fun a ↦ U a ∩ interior (f ⁻¹' (Subtype.val '' R a))
  have hf (x : S) (hx : x.val = vertex (roundVertex x.val)) : ContinuousAt f x := by
    have h : ContinuousAt roundVertex x.val := by
      simpa only [← hx] using round_cont (roundVertex x.val)
    exact h.comp continuous_subtypeVal.continuousAt
  have hd (x : S) (hx : x.val = vertex (roundVertex x.val)) : f x ∈ D :=
    show vertex (roundVertex x.val) ∈ S by rw [← hx]; exact x.property
  refine ⟨V, fun a ↦ (ho a).inter isOpen_interior, ?_, fun _ ↦ inter_subset_left, ?_⟩
  · intro x
    rcases cases_tree x.val with hx | ⟨t, ht⟩
    · obtain ⟨s, hs, hfin⟩ := hrl ⟨f x, hd x hx⟩
      have hdOpen : IsOpen D := hS.preimage vertex_emb.continuous
      obtain ⟨B, hBs, hBo, hb⟩ := mem_nhds_iff.mp hs
      have hB := (hdOpen.isOpenMap_subtypeVal B hBo).mem_nhds (mem_image_of_mem _ hb)
      refine ⟨f ⁻¹' (Subtype.val '' B), hf x hx hB, hfin.subset ?_⟩
      rintro a ⟨y, hy, hy'⟩
      obtain ⟨b, hb, he⟩ := (show y ∈ f ⁻¹' (Subtype.val '' R a) from interior_subset hy.2)
      have hh : b.val ∈ Subtype.val '' B := by rw [he]; exact hy'
      obtain ⟨c, hc, hcb⟩ := hh
      exact ⟨b, hb, hBs (Subtype.val_injective hcb ▸ hc)⟩
    · let K := (Subtype.val : D → Space) ⁻¹' {principal t, strictPrincipal t}
      have hK : K.Finite := ((finite_singleton _).insert _).preimage
        Subtype.val_injective.injOn
      refine ⟨Subtype.val ⁻¹' arc t, continuous_subtypeVal.continuousAt
        ((arc_open t).mem_nhds ht), (hK.biUnion fun b _ ↦ hrl.point_finite b).subset ?_⟩
      rintro a ⟨y, hy, hy'⟩
      obtain ⟨b, hb, he⟩ := (show y ∈ f ⁻¹' (Subtype.val '' R a) from interior_subset hy.2)
      refine mem_iUnion₂.mpr ⟨b, ?_, hb⟩
      change b.val ∈ ({principal t, strictPrincipal t} : Set Space)
      rw [he]
      exact rounds hy'
  · intro x hx
    let b : D := ⟨f x, hd x hx⟩
    obtain ⟨a, ha⟩ := mem_iUnion.mp (show b ∈ ⋃ a, R a by rw [hrc]; exact mem_univ _)
    have he : g b = x := Subtype.ext hx.symm
    refine mem_iUnion.mpr ⟨a, he ▸ (show g b ∈ U a from hru a ha), mem_interior_iff_mem_nhds.mpr ?_⟩
    have hdOpen : IsOpen D := hS.preimage vertex_emb.continuous
    exact hf x hx ((hdOpen.isOpenMap_subtypeVal _ (hro a)).mem_nhds (mem_image_of_mem _ ha))

private def piece (S : Set Tree) (t : T) : Set S := Subtype.val ⁻¹' arc t

private theorem piece_open (t : T) : IsOpen (piece S t) :=
  (arc_open t).preimage continuous_subtypeVal

private theorem one_arc {x : Tree} {t u : T} (h : x ∈ arc t) (hu : x ∈ arc u) : t = u := by
  by_contra hn
  have he := congrArg (fun y : Tree ↦ y.val u) (on_arc h)
  change x.val u = _ at he
  rw [edge_other (Ne.symm hn)] at he
  unfold vertex at he
  dsimp only at he
  split at he
  · exact hu.2 he
  · exact hu.1 he

private theorem arc_refine (t : T) (U : A → Set S) (ho : ∀ a, IsOpen (U a))
    (hc : ⋃ a, U a = univ) :
    ∃ V : A → Set S, (∀ a, IsOpen (V a)) ∧ LocallyFinite V ∧
      (∀ a, V a ⊆ U a ∩ piece S t) ∧ piece S t ⊆ ⋃ a, V a := by
  let D : Set S := Subtype.val ⁻¹' range (edge t)
  have hd : IsClosed D :=
    (isCompact_range (edge_cont t)).isClosed.preimage continuous_subtypeVal
  have hsub : piece S t ⊆ D := fun x h ↦ ⟨_, (on_arc h).symm⟩
  let e : D → I := fun x ↦ ⟨x.val.val.val t, x.val.val.property.1 t⟩
  have he : Continuous e :=
    ((continuous_apply t).comp
      (continuous_subtypeVal.comp (continuous_subtypeVal.comp continuous_subtypeVal))).subtype_mk _
  have heq : edge t ∘ e = Subtype.val ∘ (Subtype.val : D → S) := by
    funext x
    obtain ⟨r, hr⟩ := (show x.val.val ∈ range (edge t) from x.property)
    have hh : e x = r := Subtype.ext (show x.val.val.val t = r.val by rw [← hr, edge_self])
    exact (congrArg (edge t) hh).trans hr
  have emb : IsEmbedding e := IsEmbedding.of_comp he (edge_cont t)
    (by rw [heq]; exact IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal)
  have : MetrizableSpace D := emb.metrizableSpace
  let := metrizableSpaceMetric D
  obtain ⟨R, hro, hrc, hrl, hru⟩ := precise_refinement
    (fun a ↦ (Subtype.val : D → S) ⁻¹' U a)
    (fun a ↦ (ho a).preimage continuous_subtypeVal)
    (by rw [← preimage_iUnion, hc, preimage_univ])
  choose B hBo hB using fun a ↦ isOpen_induced_iff.mp (hro a)
  refine ⟨fun a ↦ B a ∩ piece S t, fun a ↦ (hBo a).inter (piece_open _), ?_, ?_, ?_⟩
  · intro x
    by_cases hx : x ∈ D
    · obtain ⟨s, hs, hfin⟩ := hrl ⟨x, hx⟩
      rw [IsInducing.subtypeVal.nhds_eq_comap] at hs
      obtain ⟨N, hn, hNs⟩ := mem_comap.mp hs
      refine ⟨N, hn, hfin.subset ?_⟩
      rintro a ⟨y, ⟨hy, hy'⟩, hn'⟩
      exact ⟨⟨y, hsub hy'⟩, (hB a) ▸ (show (⟨y, hsub hy'⟩ : D) ∈ Subtype.val ⁻¹' B a from hy),
        hNs hn'⟩
    · refine ⟨Dᶜ, hd.isOpen_compl.mem_nhds hx, finite_empty.subset ?_⟩
      rintro a ⟨y, hy, hn⟩
      exact (hn (hsub hy.2)).elim
  · rintro a x ⟨hx, hh⟩
    exact ⟨hru a (show (⟨x, hsub hh⟩ : D) ∈ R a by rw [← hB]; exact hx), hh⟩
  · intro x hx
    obtain ⟨a, ha⟩ := mem_iUnion.mp (show (⟨x, hsub hx⟩ : D) ∈ ⋃ a, R a by
      rw [hrc]; exact mem_univ _)
    rw [← hB] at ha
    exact mem_iUnion.mpr ⟨a, ha, hx⟩


/-- At a vertex only finitely many edges meeting a given closed remainder
can enter a sufficiently small neighbourhood. -/
private theorem active_finite (O : Set S) (ho : IsOpen O)
    (hv : ∀ x : S, x.val = vertex (roundVertex x.val) → x ∈ O) (x : S) :
    ∃ N ∈ 𝓝 x, {t | ¬piece S t ⊆ O ∧ (piece S t ∩ N).Nonempty}.Finite := by
  rcases cases_tree x.val with hx | ⟨t, ht⟩
  · obtain ⟨G, hg, he⟩ := isOpen_induced_iff.mp ho
    obtain ⟨B, hb, hb'⟩ := isOpen_induced_iff.mp hg
    have hxb : x.val.val ∈ B := by
      change x ∈ Subtype.val ⁻¹' (Subtype.val ⁻¹' B)
      rw [hb', he]
      exact hv x hx
    obtain ⟨F, u, hu, hsub⟩ := isOpen_pi_iff.mp hb x.val.val hxb
    let N := {y : S | ∀ i ∈ F, y.val.val i ∈ u i}
    have hn : N ∈ 𝓝 x := by
      have heq : N = ⋂ i ∈ F, {y : S | y.val.val i ∈ u i} := by ext; simp [N]
      rw [heq]
      exact (biInter_mem F.finite_toSet).mpr fun i hi ↦
        ((continuous_apply i).comp (continuous_subtypeVal.comp continuous_subtypeVal)).continuousAt
          ((hu i hi).1.mem_nhds (hu i hi).2)
    refine ⟨N, hn, F.finite_toSet.subset ?_⟩
    rintro t ⟨hnot, y, hy, hyN⟩
    by_contra ht
    apply hnot
    intro z hz
    rw [← he, ← hb']
    apply hsub
    intro i hi
    have hne : i ≠ t := fun h ↦ ht (h ▸ hi)
    have heq : z.val.val i = y.val.val i := by
      rw [on_arc (show z.val ∈ arc t from hz), on_arc (show y.val ∈ arc t from hy),
        edge_other hne, edge_other hne]
    rw [heq]
    exact hyN i hi
  · refine ⟨piece S t, (piece_open t).mem_nhds ht, (finite_singleton t).subset ?_⟩
    rintro u ⟨_, y, hy, hy'⟩
    exact one_arc hy hy'

private theorem refine_open (hS : IsOpen S) : ParacompactSpace S := by
  classical
  constructor
  intro A U ho hc
  obtain ⟨V, hVo, hVl, hVu, hVc⟩ := vertex_refine hS U ho hc
  choose W hWo hWl hWu hWc using fun t ↦ arc_refine t U ho hc
  let O := ⋃ a, V a
  let R := fun a ↦ V a ∪ ⋃ t, ⋃ (_ : ¬piece S t ⊆ O), W t a
  refine ⟨A, R, fun a ↦ (hVo a).union (isOpen_iUnion fun t ↦
    isOpen_iUnion fun _ ↦ hWo t a), ?_, ?_, fun a ↦ ⟨a, union_subset (hVu a)
      (iUnion₂_subset fun t _ ↦ (hWu t a).trans inter_subset_left)⟩⟩
  · apply eq_univ_of_forall
    intro x
    by_cases hx : x ∈ O
    · obtain ⟨a, ha⟩ := mem_iUnion.mp hx
      exact mem_iUnion.mpr ⟨a, Or.inl ha⟩
    obtain ⟨t, ht⟩ := (cases_tree x.val).resolve_left (mt (hVc x) hx)
    obtain ⟨a, ha⟩ := mem_iUnion.mp (hWc t ht)
    exact mem_iUnion.mpr ⟨a, Or.inr (mem_iUnion₂.mpr ⟨t, fun h ↦ hx (h ht), ha⟩)⟩
  · intro x
    obtain ⟨N, hn, hf⟩ := active_finite O (isOpen_iUnion hVo) hVc x
    obtain ⟨M, hm, hfin⟩ := hVl x
    choose L hl hfl using fun t ↦ hWl t x
    let K := {t | ¬piece S t ⊆ O ∧ (piece S t ∩ N).Nonempty}
    refine ⟨M ∩ N ∩ ⋂ t ∈ K, L t, inter_mem (inter_mem hm hn)
      ((biInter_mem hf).mpr fun t _ ↦ hl t),
      (hfin.union (hf.biUnion fun t _ ↦ hfl t)).subset ?_⟩
    rintro a ⟨y, hy, ⟨hym, hyn⟩, hyl⟩
    rcases hy with hy | hy
    · exact Or.inl ⟨y, hy, hym⟩
    obtain ⟨t, ht, hyt⟩ := mem_iUnion₂.mp hy
    have htk : t ∈ K := ⟨ht, y, (hWu t a hyt).2, hyn⟩
    exact Or.inr (mem_iUnion₂.mpr ⟨t, htk, y, hyt, mem_iInter₂.mp hyl t htk⟩)

/-- Filling the edges preserves hereditary paracompactness. -/
theorem hereditary : HereditarilyParacompactSpace Tree :=
  TodorcevicCorsonCompactHereditary.hereditarilyParacompact_of_open_paracompact
    fun _ ↦ refine_open

private theorem separates (x : Tree) :
    ∃ C : Set T, C.Countable ∧ ∀ y : Tree, (∀ t ∈ C, y.val t = x.val t) → y = x := by
  classical
  rcases cases_tree x with hx | ⟨t, ht⟩
  · let b := roundVertex x
    let D := {t | b.val t = true}
    have hd : D.Countable := chain_countable fun s hs t ht ↦ b.property.1 s t hs ht
    have hcut : ∃ E : Set T, E.Finite ∧ (∀ t ∈ E, t ∉ D) ∧
        ∀ u, u ∉ D → (∀ t ∈ D, t ≤ u) → ∃ s ∈ E, s ≤ u := by
      rcases v_cases b with hb | ⟨t, hb⟩ | ⟨p, hp⟩
      · refine ⟨{base}, finite_singleton _, ?_, fun u _ _ ↦ ⟨base, rfl, root_le u⟩⟩
        rintro _ rfl
        simp [D, hb, blank]
      · refine ⟨{leftChild t, rightChild t}, (finite_singleton _).insert _, ?_, ?_⟩
        · rintro s (rfl | rfl)
          · simpa [D, hb, principal_apply] using (lt_leftChild t).not_ge
          · simpa [D, hb, principal_apply] using (lt_rightChild t).not_ge
        intro u hu h
        have ht : t ∈ D := by simp [D, hb, principal_apply]
        rcases lt_imp_left_or_right_le (lt_of_le_of_ne (h t ht) (by rintro rfl; exact hu ht))
          with hl | hr
        · exact ⟨_, Or.inl rfl, hl⟩
        · exact ⟨_, Or.inr rfl, hr⟩
      · have hdp (t : T) : t ∈ D ↔ p.val t = true := by simp [D, hp, path]
        by_cases hu : ∃ u, ∀ t ∈ D, t ≤ u
        · obtain ⟨u, hu⟩ := hu
          obtain ⟨w, hw, hw', he, hle⟩ := exists_lub_of_upperBound (x := p)
            (fun t ht ↦ hu t ((hdp t).mpr ht))
          refine ⟨{w}, finite_singleton _, ?_, fun s _ h ↦
            ⟨w, rfl, hle s (fun t ht ↦ h t ((hdp t).mpr ht))⟩⟩
          rintro _ rfl
          rw [hdp, he, FirstCountableCorsonNonEberlein.strictPrincipal_apply]
          exact lt_irrefl _
        exact ⟨∅, finite_empty, by simp, fun u _ h ↦ (hu ⟨u, h⟩).elim⟩
    obtain ⟨E, hf, he, hcut⟩ := hcut
    have hval (t) : x.val t = if t ∈ D then 1 else 0 := by
      have hxb : x = vertex b := hx
      rw [hxb]
      simp [vertex, D]
    refine ⟨D ∪ E, hd.union hf.countable, fun y h ↦ ?_⟩
    ext u
    by_cases hu : u ∈ D
    · exact h u (.inl hu)
    rw [hval, ite_eq_right hu]
    by_contra hn
    have hub (t) (ht : t ∈ D) : t ≤ u := by
      have hty : y.val t = 1 := by rw [h t (.inl ht), hval, ite_eq_left ht]
      have hne : y.val t ≠ 0 := by simp [hty]
      exact (((y.property.2.1 t u).resolve_left hne).resolve_left hn).resolve_right
        fun hle ↦ hu (b.property.2 _ _ ht hle)
    obtain ⟨s, hs, hsu⟩ := hcut u hu hub
    have hsz : y.val s = 0 := by rw [h s (.inr hs), hval, ite_eq_right (he s hs)]
    rcases hsu.eq_or_lt with rfl | hlt
    · exact hn hsz
    exact zero_ne_one (hsz.symm.trans ((y.property.2.2 s u hlt).resolve_left hn))
  · refine ⟨{t}, finite_singleton t |>.countable, fun y h ↦ ?_⟩
    have he := h t rfl
    have hy : y ∈ arc t := ⟨he.symm ▸ ht.1, he.symm ▸ ht.2⟩
    exact (on_arc hy).trans ((congrArg (edge t) (Subtype.ext he)).trans (on_arc ht).symm)

/-- Each point is determined by a countable set of coordinates. -/
theorem first_countable : FirstCountableTopology Tree := by
  apply firstCountableTopology_of_regularSpace_of_isGδ_closure _
    (fun _ ↦ ⟨univ, univ_mem, isCompact_univ.isCountablyCompact⟩)
  intro x
  obtain ⟨C, hc, h⟩ := separates x
  have he : closure {x} = ⋂ t ∈ C, {y : Tree | y.val t = x.val t} := by
    rw [isClosed_singleton.closure_eq]
    ext y
    simp only [mem_singleton_iff, mem_iInter, mem_ofPred_eq]
    exact ⟨by rintro rfl _ _; rfl, h y⟩
  rw [he]
  exact IsGδ.biInter hc fun t _ ↦
    IsGδ.preimage ((continuous_apply t).comp continuous_subtypeVal) isClosed_singleton.isGδ

/-- The open edges form an uncountable disjoint family. -/
theorem not_chain_condition :
    ¬(∀ S : Set (Set Tree), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) := by
  intro h
  have hn (t : T) : (arc t).Nonempty := by
    refine ⟨edge t ⟨1/2, by norm_num⟩, ?_⟩
    simp only [arc, mem_ofPred_eq, edge_self]
    norm_num
  have hinj : Injective arc := by
    intro t u he
    obtain ⟨x, hx⟩ := hn t
    exact one_arc hx (he ▸ hx)
  have hr : (range arc).Countable := by
    apply h
    · rintro _ ⟨t, rfl⟩
      exact ⟨arc_open t, hn t⟩
    · rintro _ ⟨t, rfl⟩ _ ⟨u, rfl⟩ hne
      exact disjoint_left.mpr fun _ ht hu ↦ hne (congrArg arc (one_arc ht hu))
  have : Countable T := Set.countable_univ_iff.mp (by simpa using hr.preimage hinj)
  have : MetrizableSpace (T → Bool) := inferInstance
  exact FirstCountableCorsonNonEberlein.not_metrizableSpace
    (IsEmbedding.subtypeVal (p := IsPath)).metrizableSpace

open FrontierMined

/-- The filled tree witnesses TBE-OP-5002. -/
theorem op5002 :
    CompactHausdorffRowMUA4x007HereditarilyParacompactAndNotEberleinCompactAnHE82895 :=
  ⟨Tree, inferInstance, inferInstance, connected, corson, not_eberlein, hereditary, inferInstance⟩

/-- The same tree witnesses TBE-OP-5005. -/
theorem op5005 :
    CompactHausdorffRowMUA4x010CompletelyNormalAndNotEberleinCompactAndCorsonH2C8EDE := by
  have := hereditary
  exact ⟨Tree, inferInstance, inferInstance,
    CompactHausdorff.hereditarilyParacompact_t2_completelyNormal,
    connected, corson, not_eberlein, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.CorsonTree
