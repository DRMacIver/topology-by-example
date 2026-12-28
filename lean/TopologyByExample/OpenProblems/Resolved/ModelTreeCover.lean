/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
import TopologyByExample.OpenProblems.Resolved.ModelTreeProper
public import TopologyByExample.OpenProblems.Resolved.ModelTreeTopology

/-!
# Collectionwise Hausdorff trees under the Proper Forcing Axiom

Under the Proper Forcing Axiom every collectionwise Hausdorff tree of height `ω₁` with countable
levels is countably paracompact in the tree topology.

By `exists_tails` the tree is covered by disjoint tails of branches and countably many antichains.
The heights of the elements of an antichain are not stationary, so there is a closed unbounded set
`C` such that every node with height in `C` lies in one of the tails. Let `P 0 ⊆ P 1 ⊆ …` be an open
cover. Every tail `c` is contained in some `P (N c)` from some height on, and `C` can be chosen so
that this holds above every node of `c` with height in `C`. The nodes whose height is not a limit of
`C` form a union of disjoint countable open sets, the blocks between consecutive elements of `C`.
Each block meets exactly those tails that pass through its bottom, in closed sets. So there is a
locally constant function `φ` on the tree with `t ∈ P (φ t)` for all `t`, which takes the value
`N c` on `c`. The sets on which `φ` is constant give the locally finite refinement.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal Filter

namespace TopologyByExample.OpenProblems.Resolved.TreeTails

variable {T : Type} [PartialOrder T] [TopologicalSpace T] {ht : T → OmegaOne}

/-- A tail is contained in one of the members of an increasing open cover, from some height on. -/
private theorem exists_index (hO : IsTreeTopology T) (hT : IsTree ht) {P : ℕ → Set T}
    (hP : ∀ n, IsOpen (P n)) (hPm : Monotone P) (hPc : ∀ t, ∃ n, t ∈ P n) {c : Set T}
    (hc : IsTail ht c) : ∃ n ζ, ∀ t ∈ c, ζ ≤ ht t → t ∈ P n := by
  by_contra! h
  choose t htc hζ htP using h
  obtain ⟨u, hu, huc⟩ := hc.base
  let a (k : ℕ) : OmegaOne := Nat.rec (Order.succ (ht u)) (fun k α ↦ Order.succ (ht (t k α))) k
  have ha (k : ℕ) : a (k + 1) = Order.succ (ht (t k (a k))) := rfl
  have hlt (k : ℕ) : a k < a (k + 1) := by
    rw [ha]
    exact (hζ k (a k)).trans_lt (Order.lt_succ _)
  have hbdd : BddAbove (range a) := OmegaOne.bddAbove_of_countable (countable_range _)
  have hle (k : ℕ) : a k ≤ ⨆ k, a k := le_ciSup hbdd k
  obtain ⟨x₁, hx₁, hx₁a⟩ := hc.unbounded (⨆ k, a k)
  obtain ⟨x, hx, hxa⟩ := hT.exists_le x₁ hx₁a
  have hux : ht u < ht x := (Order.lt_succ (ht u)).trans_le ((hle 0).trans_eq hxa.symm)
  have hxc : x ∈ c := huc x₁ hx₁ x (hT.lt_of_ht (hu _ hx₁).le hx hux) hx
  obtain ⟨n, hn⟩ := hPc x
  rcases (hO _).1 (hP n) x hn with h1 | ⟨s, hs, h1⟩
  · obtain ⟨s, hs, -⟩ := hT.exists_lt x _ hux
    exact h1 s hs
  · obtain ⟨k, hk⟩ := exists_lt_of_lt_ciSup ((hT.lt _ _ hs).trans_eq hxa)
    have hk' : ht s < a (max k n) :=
      hk.trans_le ((strictMono_nat_of_lt_succ hlt).monotone (le_max_left k n))
    have hy : ht (t (max k n) (a (max k n))) < ht x := by
      exact ((Order.lt_succ _).trans_eq (ha _).symm).trans_le
        ((hle (max k n + 1)).trans_eq hxa.symm)
    have hyx : t (max k n) (a (max k n)) ≤ x := by
      rcases hc.chain _ (htc _ _) x hxc with h2 | h2
      · exact h2
      · exact ((hT.mono h2).not_gt hy).elim
    exact htP _ _ (hPm (le_max_right k n)
      (h1 ⟨hT.lt_of_ht hs.le hyx (hk'.trans_le (hζ _ _)), hyx⟩))

/-- On a countable open set there is a locally constant choice of members of an open cover, which
extends a given one on a closed subset. -/
private theorem exists_block (hO : IsTreeTopology T) (hT : IsTree ht)
    (hC : IsCollectionwiseHausdorff T) {P : ℕ → Set T} (hP : ∀ n, IsOpen (P n))
    (hPc : ∀ t, ∃ n, t ∈ P n) {K L : Set T} (hK : IsOpen K) (hKc : K.Countable)
    (hL : IsOpen (K \ L)) (m : T → ℕ)
    (hm : ∀ t ∈ K, ∃ W, IsOpen W ∧ t ∈ W ∧ ∀ s ∈ W, m s = m t)
    (hLP : ∀ t ∈ K, t ∈ L → t ∈ P (m t)) :
    ∃ φ : T → ℕ, ∀ t ∈ K, t ∈ P (φ t) ∧ (t ∈ L → φ t = m t) ∧
      ∃ W, IsOpen W ∧ t ∈ W ∧ ∀ s ∈ W, s ∈ K ∧ φ s = φ t := by
  classical
  have h (t : T) : ∃ (B : Set T) (v : ℕ), t ∈ K → IsClopen B ∧ t ∈ B ∧ B ⊆ K ∧ B ⊆ P v ∧
      ∀ s ∈ B, s ∈ L → v = m s := by
    by_cases htK : t ∈ K
    · by_cases htL : t ∈ L
      · obtain ⟨W, hW, htW, hWm⟩ := hm t htK
        obtain ⟨B, hB, htB, hBs⟩ := hO.exists_clopen hT hC ((hW.inter hK).inter (hP (m t)))
          ⟨⟨htW, htK⟩, hLP t htK htL⟩
        exact ⟨B, m t, fun _ ↦ ⟨hB, htB, fun s hs ↦ (hBs hs).1.2, fun s hs ↦ (hBs hs).2,
          fun s hs _ ↦ (hWm s (hBs hs).1.1).symm⟩⟩
      · obtain ⟨n, hn⟩ := hPc t
        obtain ⟨B, hB, htB, hBs⟩ := hO.exists_clopen hT hC (hL.inter (hP n)) ⟨⟨htK, htL⟩, hn⟩
        exact ⟨B, n, fun _ ↦ ⟨hB, htB, fun s hs ↦ (hBs hs).1.1, fun s hs ↦ (hBs hs).2,
          fun s hs hsL ↦ ((hBs hs).1.2 hsL).elim⟩⟩
    · exact ⟨∅, 0, fun h ↦ (htK h).elim⟩
  choose B v hB using h
  obtain ⟨e, he⟩ := countable_iff_exists_injOn.1 hKc
  -- the first member of the list that contains a given point
  have hex (s : T) : ∃ t, s ∈ K → t ∈ K ∧ s ∈ B t ∧ ∀ t' ∈ K, s ∈ B t' → e t ≤ e t' := by
    by_cases hs : s ∈ K
    · obtain ⟨t, ⟨h1, h2⟩, h3⟩ := exists_minimalFor_of_wellFoundedLT
        (fun t ↦ t ∈ K ∧ s ∈ B t) e ⟨s, hs, (hB s hs).2.1⟩
      exact ⟨t, fun _ ↦ ⟨h1, h2, fun t' h4 h5 ↦ (le_total (e t) (e t')).elim id (h3 ⟨h4, h5⟩)⟩⟩
    · exact ⟨s, fun h ↦ (hs h).elim⟩
  choose f hf using hex
  refine ⟨fun s ↦ v (f s), fun t htK ↦ ?_⟩
  obtain ⟨h1, h2, h3⟩ := hf t htK
  obtain ⟨hcl, -, hBK, hBP, hBL⟩ := hB _ h1
  refine ⟨hBP h2, hBL t h2, B (f t) ∩ ⋂ t' ∈ {t' | t' ∈ K ∧ e t' < e (f t)}, (B t')ᶜ, ?_, ?_, ?_⟩
  · refine hcl.isOpen.inter (Finite.isOpen_biInter ?_ fun t' ht' ↦ (hB t' ht'.1).1.compl.isOpen)
    exact Finite.of_injOn (f := e) (fun t' ht' ↦ ht'.2) (he.mono fun t' ht' ↦ ht'.1)
      (finite_Iio (e (f t)))
  · exact ⟨h2, mem_iInter₂.2 fun t' ht' h4 ↦ (h3 t' ht'.1 h4).not_gt ht'.2⟩
  · rintro s ⟨hs, hs'⟩
    have hsK := hBK hs
    obtain ⟨k1, k2, k3⟩ := hf s hsK
    refine ⟨hsK, congrArg v (he k1 h1 ((k3 _ h1 hs).antisymm ?_))⟩
    by_contra! hlt
    exact mem_iInter₂.1 hs' (f s) ⟨k1, hlt⟩ k2

/-- The main step: a locally constant choice of members of an increasing open cover. -/
private theorem exists_choice (hO : IsTreeTopology T) (hT : IsTree ht)
    (hC : IsCollectionwiseHausdorff T) {R : Set (Set T)} {E : ℕ → Set T}
    (hR : ∀ c ∈ R, IsTail ht c) (hRd : ∀ c ∈ R, ∀ d ∈ R, c ≠ d → Disjoint c d)
    (hE : ∀ i, ∀ s ∈ E i, ∀ t ∈ E i, ¬ s < t) (hRE : ∀ t, (∃ c ∈ R, t ∈ c) ∨ ∃ i, t ∈ E i)
    {P : ℕ → Set T} (hP : ∀ n, IsOpen (P n)) (hPm : Monotone P) (hPc : ∀ t, ∃ n, t ∈ P n) :
    ∃ φ : T → ℕ, ∀ t, t ∈ P (φ t) ∧ ∃ W, IsOpen W ∧ t ∈ W ∧ ∀ s ∈ W, φ s = φ t := by
  classical
  have huniq {c d : Set T} (hc : c ∈ R) (hd : d ∈ R) {t : T} (h1 : t ∈ c) (h2 : t ∈ d) : c = d :=
    by_contra fun h ↦ disjoint_left.1 (hRd c hc d hd h) h1 h2
  choose! N ζ hN using fun c hc ↦ exists_index hO hT hP hPm hPc (hR c hc)
  choose! u hu huc using fun c hc ↦ (hR c hc).base
  -- the closed unbounded set
  have h1 (i : ℕ) : ∃ C, IsClub C ∧ Disjoint (ht '' E i) C :=
    not_isStationary_iff.1 (hO.not_isStationary hT hC (hE i))
  choose C₁ hC₁ hC₁d using h1
  have h2 (α : OmegaOne) : ∃ β, ∀ c ∈ R, (∃ t ∈ c, ht t ≤ α) → ζ c ≤ β := by
    have hc : {c | c ∈ R ∧ ∃ t ∈ c, ht t ≤ α}.Countable := by
      rcases isEmpty_or_nonempty T with hT' | hT'
      · exact countable_empty.mono fun c hc ↦ hT'.elim hc.2.choose
      choose! g hg hgα using fun c (hc : c ∈ {c | c ∈ R ∧ ∃ t ∈ c, ht t ≤ α}) ↦ hc.2
      refine MapsTo.countable_of_injOn (f := g) (fun c hc ↦ ?_) (fun c hc d hd h ↦ ?_)
        (hT.countable_lt (Order.succ α))
      · exact (hgα c hc).trans_lt (Order.lt_succ _)
      · exact huniq hc.1 hd.1 (hg c hc) (h ▸ hg d hd)
    obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (hc.image ζ)
    exact ⟨β, fun c hc h ↦ hβ (mem_image_of_mem ζ ⟨hc, h⟩)⟩
  choose h hh using h2
  let C : Set OmegaOne := (⋂ i, C₁ i) ∩ {β | ⊥ < β ∧ ∀ δ < β, Order.succ δ < β ∧ h δ < β}
  have hCl : IsClub C := (IsClub.iInter_of_countable CountableStationary.cof_ne hC₁).inter
    CountableStationary.cof_ne (CountableStationary.isClub_closed h)
  have hCt (t : T) (htC : ht t ∈ C) : ∃ c ∈ R, t ∈ c ∧ ζ c < ht t := by
    rcases hRE t with ⟨c, hc, htc⟩ | ⟨i, hi⟩
    · obtain ⟨s, hs, hsu⟩ := hT.exists_lt t _ (htC.2.2 _ (hT.lt _ _ (hu c hc t htc))).1
      refine ⟨c, hc, htc, (hh (ht s) c hc ⟨s, huc c hc t htc s ?_ hs.le, le_rfl⟩).trans_lt
        (htC.2.2 _ (hT.lt _ _ hs)).2⟩
      exact hT.lt_of_ht (hu c hc t htc).le hs.le ((Order.lt_succ _).trans_eq hsu.symm)
    · exact (disjoint_left.1 (hC₁d i) (mem_image_of_mem ht hi) (mem_iInter.1 htC.1 i)).elim
  choose! c hcR htc hζc using hCt
  -- above a node of `c` with height in `C`, the tail `c` is contained in `P (N c)`
  have hcP {d : Set T} (hd : d ∈ R) {s t : T} (hs : ht s ∈ C) (hsd : s ∈ d) (htd : t ∈ d)
      (hst : ht s ≤ ht t) : t ∈ P (N d) := by
    refine hN d hd t htd ?_
    rw [huniq hd (hcR s hs) hsd (htc s hs)]
    exact (hζc s hs).le.trans hst
  -- the node of height `γ` below a node
  have hdown (γ : OmegaOne) (t : T) : ∃ s, γ ≤ ht t → s ≤ t ∧ ht s = γ := by
    by_cases hγ : γ ≤ ht t
    · obtain ⟨s, hs⟩ := hT.exists_le t hγ
      exact ⟨s, fun _ ↦ hs⟩
    · exact ⟨t, fun h ↦ (hγ h).elim⟩
  choose r hr using hdown
  have hrr {γ : OmegaOne} {s t : T} (hst : s ≤ t) (hγ : γ ≤ ht s) : r γ s = r γ t :=
    hT.eq_of_ht ((hr γ s hγ).1.trans hst) (hr γ t (hγ.trans (hT.mono hst))).1
      ((hr γ s hγ).2.trans (hr γ t (hγ.trans (hT.mono hst))).2.symm)
  -- the blocks
  let K (γ : OmegaOne) : Set T := {t | γ < ht t ∧ ∀ δ ∈ C, δ < ht t → δ ≤ γ}
  let K₀ : Set T := {t | ∀ δ ∈ C, ht t ≤ δ}
  have hcount (δ : OmegaOne) : {t | ht t ≤ δ}.Countable :=
    (hT.countable_lt (Order.succ δ)).mono fun t (h : ht t ≤ δ) ↦ h.trans_lt (Order.lt_succ _)
  have hdownK {γ t} (htK : t ∈ K γ) {s} (hs : r γ t < s) (hst : s ≤ t) :
      γ < ht s ∧ r γ s = r γ t ∧ s ∈ K γ := by
    have h1 : γ < ht s := (hr γ t htK.1.le).2.symm.trans_lt (hT.lt _ _ hs)
    exact ⟨h1, hrr hst h1.le, h1, fun δ hδ hδs ↦ htK.2 δ hδ (hδs.trans_le (hT.mono hst))⟩
  have hrlt {γ t} (htK : t ∈ K γ) : r γ t < t :=
    (hr γ t htK.1.le).1.lt_of_ne fun he ↦ htK.1.ne' ((congrArg ht he).symm.trans
      (hr γ t htK.1.le).2)
  have hnbhd {γ t} (htK : t ∈ K γ) {F : Set T} (hF : ∀ s, r γ t < s → s ≤ t → s ∈ F) :
      ∃ W, IsOpen W ∧ t ∈ W ∧ W ⊆ F :=
    ⟨_, hO.isOpen_Ioc (r γ t) t, ⟨hrlt htK, le_rfl⟩, fun s hs ↦ hF s hs.1 hs.2⟩
  have hKo (γ : OmegaOne) : IsOpen (K γ) := isOpen_iff_forall_mem_open.2 fun t htK ↦ by
    obtain ⟨W, h1, h2, h3⟩ := hnbhd htK (F := K γ) fun s h1 h2 ↦ (hdownK htK h1 h2).2.2
    exact ⟨W, h3, h1, h2⟩
  have hKc (γ : OmegaOne) : (K γ).Countable := by
    obtain ⟨δ, hδ, hγδ⟩ := hCl.isCofinal (Order.succ γ)
    refine (hcount δ).mono fun t htK ↦ show ht t ≤ δ from not_lt.1 fun hlt ↦ ?_
    exact (htK.2 δ hδ hlt).not_gt ((Order.lt_succ γ).trans_le hγδ)
  have hrC {γ} (hγ : γ ∈ C) {t} (htK : γ ≤ ht t) : ht (r γ t) ∈ C := by
    rw [(hr γ t htK).2]
    exact hγ
  let L (γ : OmegaOne) : Set T := {t | t ∈ c (r γ t)}
  have hblock (γ : OmegaOne) : ∃ φ : T → ℕ, γ ∈ C → ∀ t ∈ K γ, t ∈ P (φ t) ∧
      (t ∈ L γ → φ t = N (c (r γ t))) ∧ ∃ W, IsOpen W ∧ t ∈ W ∧ ∀ s ∈ W, s ∈ K γ ∧ φ s = φ t := by
    by_cases hγ : γ ∈ C
    · obtain ⟨φ, hφ⟩ := exists_block hO hT hC hP hPc (hKo γ) (hKc γ) (L := L γ) (by
          refine isOpen_iff_forall_mem_open.2 fun t htK ↦ ?_
          have hcl := hO.isClosed_tail hT hC (hR _ (hcR _ (hrC hγ htK.1.1.le)))
          obtain ⟨W, h1, h2, h3⟩ := hnbhd htK.1 (F := {s | γ < ht s ∧ r γ s = r γ t ∧ s ∈ K γ})
            fun s h1 h2 ↦ hdownK htK.1 h1 h2
          refine ⟨W ∩ (c (r γ t))ᶜ, fun s hs ↦ ⟨(h3 hs.1).2.2, fun hsL ↦ hs.2 ?_⟩,
            h1.inter hcl.isOpen_compl, h2, htK.2⟩
          have h4 : s ∈ c (r γ s) := hsL
          rwa [(h3 hs.1).2.1] at h4)
        (fun t ↦ N (c (r γ t)))
        (fun t htK ↦ by
          obtain ⟨W, h1, h2, h3⟩ := hnbhd htK (F := {s | γ < ht s ∧ r γ s = r γ t ∧ s ∈ K γ})
            fun s h1 h2 ↦ hdownK htK h1 h2
          exact ⟨W, h1, h2, fun s hs ↦ congrArg (fun x ↦ N (c x)) (h3 hs).2.1⟩)
        (fun t htK htL ↦ hcP (hcR _ (hrC hγ htK.1.le)) (hrC hγ htK.1.le)
          (htc _ (hrC hγ htK.1.le)) htL (hT.mono (hr γ t htK.1.le).1))
      exact ⟨φ, fun _ ↦ hφ⟩
    · exact ⟨fun _ ↦ 0, fun h ↦ (hγ h).elim⟩
  choose φ hφ using hblock
  obtain ⟨φ₀, hφ₀⟩ := exists_block hO hT hC hP hPc (K := K₀) (L := ∅)
    ((hO _).2 fun t htK ↦ by
      by_cases h : ∀ s, ¬ s < t
      · exact .inl h
      · push Not at h
        obtain ⟨s, hs⟩ := h
        exact .inr ⟨s, hs, fun x hx δ hδ ↦ (hT.mono hx.2).trans (htK δ hδ)⟩)
    (by
      obtain ⟨δ, hδ⟩ := hCl.nonempty
      exact (hcount δ).mono fun t htK ↦ htK δ hδ)
    (by
      rw [sdiff_empty]
      refine (hO _).2 fun t htK ↦ ?_
      by_cases h : ∀ s, ¬ s < t
      · exact .inl h
      · push Not at h
        obtain ⟨s, hs⟩ := h
        exact .inr ⟨s, hs, fun x hx δ hδ ↦ (hT.mono hx.2).trans (htK δ hδ)⟩)
    (fun _ ↦ 0) (fun t _ ↦ ⟨univ, isOpen_univ, mem_univ _, fun _ _ ↦ rfl⟩) (fun _ _ h ↦ h.elim)
  have hKu {γ δ t} (hγ : γ ∈ C) (hδ : δ ∈ C) (h1 : t ∈ K γ) (h2 : t ∈ K δ) : γ = δ :=
    (h2.2 γ hγ h1.1).antisymm (h1.2 δ hδ h2.1)
  let ψ (t : T) : ℕ := if t ∈ K₀ then φ₀ t else
    if h : ∃ γ ∈ C, t ∈ K γ then φ h.choose t else N (c t)
  have hψ₀ {t} (h : t ∈ K₀) : ψ t = φ₀ t := by simp only [ψ, h, ite_true]
  have hψK {γ t} (hγ : γ ∈ C) (h : t ∈ K γ) : ψ t = φ γ t := by
    have h0 : t ∉ K₀ := fun h0 ↦ (h0 γ hγ).not_gt h.1
    have h1 : ∃ γ ∈ C, t ∈ K γ := ⟨γ, hγ, h⟩
    simp only [ψ, h0, ite_false, h1, dite_eq_left]
    rw [hKu h1.choose_spec.1 hγ h1.choose_spec.2 h]
  refine ⟨ψ, fun t ↦ ?_⟩
  by_cases h0 : t ∈ K₀
  · obtain ⟨h1, -, W, hW, htW, h2⟩ := hφ₀ t h0
    exact ⟨hψ₀ h0 ▸ h1, W, hW, htW, fun s hs ↦
      (hψ₀ (h2 s hs).1).trans ((h2 s hs).2.trans (hψ₀ h0).symm)⟩
  by_cases h1 : ∃ γ ∈ C, t ∈ K γ
  · obtain ⟨γ, hγ, h1⟩ := h1
    obtain ⟨h1', -, W, hW, htW, h2⟩ := hφ γ hγ t h1
    exact ⟨hψK hγ h1 ▸ h1', W, hW, htW, fun s hs ↦
      (hψK hγ (h2 s hs).1).trans ((h2 s hs).2.trans (hψK hγ h1).symm)⟩
  have hψt : ψ t = N (c t) := by simp only [ψ, h0, h1, ite_false, dite_eq_right, not_false_eq_true]
  -- the height of `t` is a limit of elements of `C`
  have h2 : ∃ δ ∈ C, δ < ht t := by
    by_contra! h
    exact h0 h
  have hne : (C ∩ Iio (ht t)).Nonempty := h2
  have hlub := isLUB_csSup hne ⟨ht t, fun δ hδ ↦ hδ.2.le⟩
  have hsup : sSup (C ∩ Iio (ht t)) = ht t := by
    refine (hlub.2 fun δ hδ ↦ hδ.2.le).eq_of_not_lt fun hlt ↦ h1 ?_
    exact ⟨_, hCl.isLUB_mem inter_subset_left hne hlub, hlt, fun δ hδ hδt ↦ hlub.1 ⟨hδ, hδt⟩⟩
  have htC : ht t ∈ C := hsup ▸ hCl.isLUB_mem inter_subset_left hne hlub
  obtain ⟨δ, ⟨hδ, hδt⟩, huδ⟩ := exists_lt_of_lt_csSup hne
    ((hT.lt _ _ (hu _ (hcR t htC) t (htc t htC))).trans_eq hsup.symm)
  have hyt : r δ t < t := (hr δ t hδt.le).1.lt_of_ne fun he ↦
    hδt.ne ((hr δ t hδt.le).2.symm.trans (congrArg ht he))
  refine ⟨hψt ▸ hcP (hcR t htC) htC (htc t htC) (htc t htC) le_rfl, _,
    hO.isOpen_Ioc (r δ t) t, ⟨hyt, le_rfl⟩, fun s hs ↦ ?_⟩
  rw [hψt]
  have hδs : δ < ht s := (hr δ t hδt.le).2.symm.trans_lt (hT.lt _ _ hs.1)
  have hmem {x : T} (hx : x ≤ t) (h : δ ≤ ht x) : x ∈ c t := huc _ (hcR t htC) t (htc t htC) x
    (hT.lt_of_ht (hu _ (hcR t htC) t (htc t htC)).le hx (huδ.trans_le h)) hx
  by_cases h3 : ∃ γ ∈ C, s ∈ K γ
  · obtain ⟨γ, hγ, h3⟩ := h3
    have hδγ : δ ≤ γ := h3.2 δ hδ hδs
    have h4 : c (r γ s) = c t := by
      refine huniq (hcR _ (hrC hγ h3.1.le)) (hcR t htC) (htc _ (hrC hγ h3.1.le)) (hmem ?_ ?_)
      · exact (hr γ s h3.1.le).1.trans hs.2
      · exact hδγ.trans_eq (hr γ s h3.1.le).2.symm
    rw [hψK hγ h3, (hφ γ hγ s h3).2.1 (show s ∈ c (r γ s) from h4 ▸ hmem hs.2 hδs.le), h4]
  · have h4 : s ∉ K₀ := fun h ↦ (h δ hδ).not_gt hδs
    have h5 : ψ s = N (c s) := by simp only [ψ, h3, h4, ite_false, dite_eq_right, not_false_eq_true]
    have hne' : (C ∩ Iio (ht s)).Nonempty := ⟨δ, hδ, hδs⟩
    have hlub' := isLUB_csSup hne' ⟨ht s, fun δ hδ ↦ hδ.2.le⟩
    have hsup' : sSup (C ∩ Iio (ht s)) = ht s := by
      refine (hlub'.2 fun δ hδ ↦ hδ.2.le).eq_of_not_lt fun hlt ↦ h3 ?_
      exact ⟨_, hCl.isLUB_mem inter_subset_left hne' hlub', hlt, fun δ hδ hδt ↦ hlub'.1 ⟨hδ, hδt⟩⟩
    have hsC : ht s ∈ C := hsup' ▸ hCl.isLUB_mem inter_subset_left hne' hlub'
    rw [h5, huniq (hcR s hsC) (hcR t htC) (htc s hsC) (hmem hs.2 hδs.le)]

/-- Under the Proper Forcing Axiom a collectionwise Hausdorff tree of height at most `ω₁` with
countable levels is countably paracompact. -/
theorem countablyParacompactSpace_of_pfa (h : SetTheory.PFA) (hO : IsTreeTopology T)
    (hT : IsTree ht) (hC : IsCollectionwiseHausdorff T) : CountablyParacompactSpace T := by
  obtain ⟨R, E, hR, hRd, hE, hRE⟩ := exists_tails h hT
  refine ⟨fun U hUc hUo hUu ↦ ?_⟩
  rcases U.eq_empty_or_nonempty with rfl | hUn
  · exact ⟨∅, by simp, hUu, fun x ↦ ⟨univ, univ_mem, toFinite _⟩, by simp⟩
  obtain ⟨O, rfl⟩ := hUc.exists_eq_range hUn
  let P (n : ℕ) : Set T := ⋃ i ∈ Iic n, O i
  obtain ⟨φ, hφ⟩ := exists_choice hO hT hC hR hRd hE hRE (P := P)
    (fun n ↦ isOpen_biUnion fun i _ ↦ hUo _ (mem_range_self i))
    (fun m n hmn ↦ biUnion_subset_biUnion_left (Iic_subset_Iic.2 hmn)) (fun t ↦ by
      obtain ⟨_, ⟨i, rfl⟩, hi⟩ := (hUu ▸ mem_univ t : t ∈ ⋃₀ range O)
      exact ⟨i, mem_iUnion₂.2 ⟨i, mem_Iic.2 le_rfl, hi⟩⟩)
  have hφo (k : ℕ) : IsOpen (φ ⁻¹' {k}) := isOpen_iff_forall_mem_open.2 fun t ht' ↦ by
    obtain ⟨-, W, hW, htW, h1⟩ := hφ t
    exact ⟨W, fun s hs ↦ (h1 s hs).trans ht', hW, htW⟩
  refine ⟨(fun p : ℕ × ℕ ↦ φ ⁻¹' {p.1} ∩ O p.2) '' {p | p.2 ≤ p.1}, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨p, -, rfl⟩
    exact (hφo _).inter (hUo _ (mem_range_self _))
  · refine eq_univ_of_forall fun t ↦ ?_
    obtain ⟨i, hi, hti⟩ := mem_iUnion₂.1 (hφ t).1
    exact ⟨_, ⟨(φ t, i), hi, rfl⟩, rfl, hti⟩
  · refine fun t ↦ ⟨φ ⁻¹' {φ t}, (hφo _).mem_nhds rfl, ?_⟩
    have hfin : ((fun p : ℕ × ℕ ↦ φ ⁻¹' {p.1} ∩ O p.2) '' ({φ t} ×ˢ Iic (φ t))).Finite :=
      ((finite_singleton _).prod (finite_Iic _)).image _
    refine Finite.of_finite_image (f := Subtype.val) (hfin.subset ?_) Subtype.val_injective.injOn
    rintro _ ⟨⟨_, ⟨k, i⟩, hi, rfl⟩, ⟨s, ⟨hs, -⟩, hs'⟩, rfl⟩
    obtain rfl : k = φ t := (show φ s = k from hs).symm.trans hs'
    exact ⟨(φ t, i), ⟨rfl, hi⟩, rfl⟩
  · rintro _ ⟨p, -, rfl⟩
    exact ⟨_, mem_range_self p.2, inter_subset_right⟩

/-- Under the Proper Forcing Axiom every collectionwise Hausdorff tree of height `ω₁` with countable
levels is countably paracompact in the tree topology. -/
theorem op3687 (h : SetTheory.PFA) :
    Opit1SetTheoretic.WatsonCwhOmegaOneTreeCountablyParacompact :=
  fun _ _ _ ht h1 h2 h3 h4 hO hC ↦ countablyParacompactSpace_of_pfa (ht := ht) h hO
    ⟨h1, h2, h3, fun α ↦ (h4 α).1⟩ hC

end TopologyByExample.OpenProblems.Resolved.TreeTails
