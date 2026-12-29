/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointKept.Prior
public import TopologyByExample.Forcing.PointKept.Readable

/-!
# Families of trees with a uniform treatment of degenerate cases

If a tree does not decide narrow sets of strings, then we replace it by the full tree, which decides
nothing. In this way every arithmetical family of trees yields a sequence to which the theorems on
heavy strings and on choices of labels apply.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.PointKept

open MeasuredQSet PartitionTight CreatureQSet Encodable RandomGuess

variable {l : ℕ → ℕ} {c : ℕ} {T : List ℕ → Prop} {A : ℕ → List ℕ → Set ℕ} {t v : List ℕ}
  {d j : ℕ}

/-- The width may be increased. -/
theorem Decides.mono_width {w w' : ℕ → ℕ} (h : Decides l T A w) (hw : ∀ j, w j ≤ w' j) :
    Decides l T A w' :=
  { h with card_le := fun j v ↦ (h.card_le j v).trans (Nat.cast_le.mpr (hw j)) }

/-- The bounds for the number of strings increase with the exponent and the number of tables. -/
theorem readWidth_mono {e e' c c' : ℕ} (he : e ≤ e') (hc : c ≤ c') (j : ℕ) :
    readWidth e c j ≤ readWidth e' c' j := by
  refine Nat.mul_le_mul hc (Nat.mul_le_mul_left _ (le_maxWidth ?_))
  exact NarrowAt.mono ⟨_, le_rfl, Nat.findGreatest_spec
    (P := fun L ↦ L ^ (e + 1) ≤ Num.k j ^ e) (Nat.zero_le _) (by simp)⟩ he

/-- The tree, or the full tree if the tree does not decide narrow sets. -/
def fixTree (l : ℕ → ℕ) (c : ℕ) (T : List ℕ → Prop) (A : ℕ → List ℕ → Set ℕ) (t : List ℕ) : Prop :=
  (Decides l T A (readWidth c c) ∧ T t) ∨ (¬ Decides l T A (readWidth c c) ∧ Full t)

/-- The sets of codes, or empty sets if the tree does not decide narrow sets. -/
def fixCodes (l : ℕ → ℕ) (c : ℕ) (T : List ℕ → Prop) (A : ℕ → List ℕ → Set ℕ) (j : ℕ)
    (v : List ℕ) : Set ℕ := {a | Decides l T A (readWidth c c) ∧ a ∈ A j v}

/-- Nothing changes if the tree decides narrow sets. -/
theorem fixTree_eq (h : Decides l T A (readWidth c c)) : fixTree l c T A = T :=
  funext fun t ↦ propext (by simp [fixTree, h])

/-- Nothing changes if the tree decides narrow sets. -/
theorem fixCodes_eq (h : Decides l T A (readWidth c c)) : fixCodes l c T A = A :=
  funext fun j ↦ funext fun v ↦ Set.ext fun a ↦ by simp [fixCodes, h]

/-- Sequences of possible labels and their extensions. -/
theorem full_app : Full (app t d) ↔ Full t ∧ d < MeasuredQSet.labels t.length := by
  constructor
  · intro h
    refine ⟨fun i b hb ↦ h i b ?_, h t.length d (by simp [app])⟩
    rw [app, List.getElem?_append_left (List.getElem?_eq_some_iff.mp hb).1, hb]
  · rintro ⟨h1, h2⟩ i b hb
    have hi := (List.getElem?_eq_some_iff.mp hb).1
    rw [app, List.length_append, List.length_singleton] at hi
    rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | rfl
    · exact h1 i b (by rwa [app, List.getElem?_append_left hi] at hb)
    · simp only [app, List.getElem?_concat_length, Option.some.injEq] at hb
      exact hb ▸ h2

/-- **The new trees always decide narrow sets.** -/
theorem decides_fix (l : ℕ → ℕ) (c : ℕ) (T : List ℕ → Prop) (A : ℕ → List ℕ → Set ℕ) :
    Decides l (fixTree l c T A) (fixCodes l c T A) (readWidth c c) := by
  by_cases h : Decides l T A (readWidth c c)
  · rwa [fixTree_eq h, fixCodes_eq h]
  · have h1 : fixTree l c T A = Full := funext fun t ↦ propext (by simp [fixTree, h])
    have h2 : fixCodes l c T A = fun _ _ ↦ ∅ :=
      funext fun j ↦ funext fun v ↦ Set.ext fun a ↦ by simp [fixCodes, h]
    rw [h1, h2]
    exact ⟨fun t d h ↦ (full_app.mp h).1, fun t h ↦ ⟨0, full_app.mpr ⟨h, labels_pos _⟩⟩,
      fun t d h ↦ (full_app.mp h).2, fun _ _ _ h ↦ h.elim, fun _ _ _ _ _ h ↦ h.elim,
      fun _ ↦ ⟨0, fun _ _ _ _ _ h ↦ h.elim⟩, fun _ _ _ ⟨_, h, _⟩ ↦ h.elim, fun _ _ ↦ by simp [strs]⟩

/-- Bounds for the number of elements, in terms of lists. -/
theorem encard_le_iff_lists {γ : Type*} {S : Set γ} {n : ℕ} :
    S.encard ≤ n ↔ ∀ t : List γ, t.Nodup → (∀ s ∈ t, s ∈ S) → t.length ≤ n := by
  classical
  constructor
  · intro h t ht hs
    have h1 : ((t.toFinset : Finset γ) : Set γ) ⊆ S := fun s hs' ↦
      hs s (List.mem_toFinset.mp (Finset.mem_coe.mp hs'))
    have h2 := (Set.encard_le_encard h1).trans h
    rw [Set.encard_coe_eq_coe_finsetCard, List.toFinset_card_of_nodup ht] at h2
    exact_mod_cast h2
  · intro h
    by_contra hc
    obtain ⟨F, hF, hFc⟩ := Set.exists_subset_encard_eq (Order.add_one_le_of_lt (not_le.mp hc))
    have hfin : F.Finite := Set.finite_of_encard_eq_coe (k := n + 1) (by rw [hFc]; norm_cast)
    have h1 := h hfin.toFinset.toList (Finset.nodup_toList _) fun s hs ↦
      hF (hfin.mem_toFinset.mp (Finset.mem_toList.mp hs))
    rw [Finset.length_toList] at h1
    have h2 : (hfin.toFinset.card : ℕ∞) = n + 1 := by
      rw [← hFc, ← Set.encard_coe_eq_coe_finsetCard, hfin.coe_toFinset]
    have h3 : hfin.toFinset.card = n + 1 := by exact_mod_cast h2
    omega

/-- The bound for the number of strings, in terms of powers. -/
theorem encard_le_readWidth_iff {γ : Type*} {S : Set γ} : S.encard ≤ readWidth c c j ↔
    ∃ G : ℕ, G ^ (c + 1) ≤ Num.k j ^ c ∧ ∀ t : List γ, t.Nodup → (∀ s ∈ t, s ∈ S) →
      t.length ≤ c * ((j + 1) * 2 ^ G) := by
  constructor
  · intro h
    exact ⟨_, Nat.findGreatest_spec (P := fun L ↦ L ^ (c + 1) ≤ Num.k j ^ c) (Nat.zero_le _)
      (by simp), encard_le_iff_lists.mp h⟩
  · rintro ⟨G, h1, h2⟩
    refine (encard_le_iff_lists.mpr h2).trans (Nat.cast_le.mpr ?_)
    exact Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ (le_maxWidth ⟨G, le_rfl, h1⟩))

variable {𝒩 : Set (Set ℕ)} {Ts : ℕ → List ℕ → Prop} {As : ℕ → ℕ → List ℕ → Set ℕ} {cs : ℕ → ℕ}

/-- **Deciding narrow sets is arithmetical.** -/
theorem ar_decides (h𝒩 : ArithClosed 𝒩) (hl : Ar 𝒩 fun p : ℕ × ℕ ↦ l p.1 = p.2)
    (hT : Ar 𝒩 fun p : ℕ × List ℕ ↦ Ts p.1 p.2)
    (hA : Ar 𝒩 fun p : (ℕ × ℕ) × List ℕ × ℕ ↦ p.2.2 ∈ As p.1.1 p.1.2 p.2.1) (hc : Primrec cs) :
    Ar 𝒩 fun i ↦ Decides l (Ts i) (As i) (readWidth (cs i) (cs i)) := by
  obtain ⟨F, hF, hFT⟩ : ∃ F : ℕ × List ℕ → Prop, Ar 𝒩 F ∧ ∀ L t, Ts L t ↔ F (L, t) :=
    ⟨_, hT, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨G, hG, hGA⟩ : ∃ G : (ℕ × ℕ) × List ℕ × ℕ → Prop, Ar 𝒩 G ∧
    ∀ L j v a, a ∈ As L j v ↔ G ((L, j), v, a) := ⟨_, hA, fun _ _ _ _ ↦ Iff.rfl⟩
  obtain ⟨E, hE, hEl⟩ : ∃ E : ℕ × ℕ → Prop, Ar 𝒩 E ∧ ∀ m v, l m = v ↔ E (m, v) :=
    ⟨_, hl, fun _ _ ↦ Iff.rfl⟩
  have hlab : Primrec MeasuredQSet.labels := Primrec.nat_iff.mpr primrec_labels
  have hk : Primrec Num.k := Num.primrec_k'
  have happ : Primrec₂ app :=
    Primrec.list_append.comp .fst (Primrec.list_cons.comp .snd (.const []))
  have hpow : Primrec₂ fun a b : ℕ ↦ a ^ b := Primrec₂.unpaired'.mp Nat.Primrec.pow
  have hS : Ar 𝒩 fun p : (ℕ × ℕ) × List ℕ × Str ↦ p.2.2 ∈ strs (As p.1.1) p.1.2 p.2.1 := by
    simp only [strs, Set.mem_ofPred_eq, hGA, listSet]
    arith h𝒩 [hG]
  obtain ⟨R, hR, hRS⟩ : ∃ R : (ℕ × ℕ) × List ℕ × Str → Prop, Ar 𝒩 R ∧
    ∀ L j v σ, σ ∈ strs (As L) j v ↔ R ((L, j), v, σ) := ⟨_, hS, fun _ _ _ _ ↦ Iff.rfl⟩
  have h1 : Ar 𝒩 fun i ↦ ∀ t d, F (i, app t d) → F (i, t) := by arith h𝒩 [hF, happ]
  have h2 : Ar 𝒩 fun i ↦ ∀ t, F (i, t) → ∃ d, F (i, app t d) := by arith h𝒩 [hF, happ]
  have h3 : Ar 𝒩 fun i ↦ ∀ t d, F (i, app t d) → d < MeasuredQSet.labels t.length := by
    arith h𝒩 [hF, happ, hlab]
  have h4 : Ar 𝒩 fun i ↦ ∀ (j : ℕ) (v : List ℕ) (a : ℕ), G ((i, j), v, a) → F (i, v) := by
    arith h𝒩 [hF, hG]
  have h5 : Ar 𝒩 fun i ↦ ∀ (j : ℕ) (v : List ℕ) (d : ℕ), F (i, app v d) → ∀ a : ℕ,
      G ((i, j), v, a) → G ((i, j), app v d, a) := by
    arith h𝒩 [hF, hG, happ]
  have h6 : Ar 𝒩 fun i ↦ ∀ j : ℕ, ∃ m : ℕ, ∀ v : List ℕ, m ≤ v.length → ∀ d, F (i, app v d) →
      ∀ a : ℕ, G ((i, j), app v d, a) → G ((i, j), v, a) := by
    arith h𝒩 [hF, hG, happ]
  have h7 : Ar 𝒩 fun i ↦ ∀ (j : ℕ) (v : List ℕ) (σ : Str), R ((i, j), v, σ) → E (j, σ.length) := by
    arith h𝒩 [hR, hE]
  have hq1 : Primrec fun p : ℕ × ℕ ↦ p.2 ^ (cs p.1 + 1) :=
    hpow.comp .snd (Primrec.succ.comp (hc.comp .fst))
  have hq2 : Primrec fun p : ℕ × ℕ ↦ Num.k p.2 ^ cs p.1 :=
    hpow.comp (hk.comp .snd) (hc.comp .fst)
  have hq3 : Primrec fun p : ℕ × ℕ × ℕ ↦ cs p.1 * ((p.2.1 + 1) * 2 ^ p.2.2) :=
    Primrec.nat_mul.comp (hc.comp .fst) (Primrec.nat_mul.comp
      (Primrec.succ.comp (Primrec.fst.comp .snd)) (hpow.comp (.const 2) (Primrec.snd.comp .snd)))
  have hc1 : Ar 𝒩 fun p : (ℕ × ℕ) × ℕ ↦ p.2 ^ (cs p.1.1 + 1) ≤ Num.k p.1.2 ^ cs p.1.1 :=
    Ar.prim h𝒩 (Primrec.nat_le.comp
      (hq1.comp (.pair (Primrec.fst.comp .fst) .snd)) (hq2.comp .fst))
  have hc2 : Ar 𝒩 fun p : (ℕ × ℕ) × ℕ × ℕ ↦ p.2.2 ≤ cs p.1.1 * ((p.1.2 + 1) * 2 ^ p.2.1) :=
    Ar.prim h𝒩 (Primrec.nat_le.comp (Primrec.snd.comp .snd) (hq3.comp
      (.pair (Primrec.fst.comp .fst) (.pair (Primrec.snd.comp .fst) (Primrec.fst.comp .snd)))))
  obtain ⟨Q1, hQ1, hQ1i⟩ : ∃ Q : (ℕ × ℕ) × ℕ → Prop, Ar 𝒩 Q ∧ ∀ i j g : ℕ,
    g ^ (cs i + 1) ≤ Num.k j ^ cs i ↔ Q ((i, j), g) := ⟨_, hc1, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨Q2, hQ2, hQ2i⟩ : ∃ Q : (ℕ × ℕ) × ℕ × ℕ → Prop, Ar 𝒩 Q ∧ ∀ i j g a : ℕ,
    a ≤ cs i * ((j + 1) * 2 ^ g) ↔ Q ((i, j), g, a) := ⟨_, hc2, fun _ _ _ _ ↦ Iff.rfl⟩
  have h8 : Ar 𝒩 fun i ↦ ∀ (j : ℕ) (v : List ℕ), ∃ g : ℕ, g ^ (cs i + 1) ≤ Num.k j ^ cs i ∧
      ∀ t : List Str, (∀ a b : ℕ, a < b → b < t.length → t[a]? ≠ t[b]?) →
        (∀ s : Str, s ∈ t → R ((i, j), v, s)) → t.length ≤ cs i * ((j + 1) * 2 ^ g) := by
    simp only [hQ1i, hQ2i]
    arith h𝒩 [hR, hQ1, hQ2]
  refine ((h1.and h𝒩 h2).and h𝒩 ((h3.and h𝒩 h4).and h𝒩 ((h5.and h𝒩 h6).and h𝒩
    (h7.and h𝒩 h8)))).of_iff fun i ↦ ?_
  have hnd (t : List Str) : (∀ a b : ℕ, a < b → b < t.length → t[a]? ≠ t[b]?) ↔ t.Nodup :=
    List.nodup_iff_getElem?_ne_getElem?.symm
  simp only [hnd, ← hFT, ← hGA, ← hRS, ← hEl, ← encard_le_readWidth_iff]
  exact ⟨fun ⟨⟨a1, a2⟩, ⟨a3, a4⟩, ⟨a5, a6⟩, a7, a8⟩ ↦
      ⟨a1, a2, a3, a4, a5, a6, fun j v σ h ↦ (a7 j v σ h).symm, a8⟩,
    fun h ↦ ⟨⟨h.down, h.next⟩, ⟨h.lt, h.mem⟩, ⟨h.up, h.settled⟩, fun j v σ h' ↦
      (h.length j v σ h').symm, h.card_le⟩⟩

/-- **Every arithmetical family of trees yields a sequence of trees which read narrow sets of
strings.** -/
theorem readsSeq_fix (h𝒩 : ArithClosed 𝒩) (hl : Ar 𝒩 fun p : ℕ × ℕ ↦ l p.1 = p.2)
    (hT : Ar 𝒩 fun p : ℕ × List ℕ ↦ Ts p.1 p.2)
    (hA : Ar 𝒩 fun p : (ℕ × ℕ) × List ℕ × ℕ ↦ p.2.2 ∈ As p.1.1 p.1.2 p.2.1) (hc : Primrec cs) :
    ReadsSeq 𝒩 l (fun i ↦ succs (fixTree l (cs i) (Ts i) (As i)))
      (fun i ↦ strs (fixCodes l (cs i) (Ts i) (As i)))
      (fun i ↦ lev (fixTree l (cs i) (Ts i) (As i)) (fixCodes l (cs i) (Ts i) (As i)))
      (fun i ↦ readWidth (cs i) (cs i)) := by
  have hF := ar_full h𝒩
  obtain ⟨Q, hQ, hQd⟩ : ∃ Q : ℕ → Prop, Ar 𝒩 Q ∧ ∀ i,
    Decides l (Ts i) (As i) (readWidth (cs i) (cs i)) ↔ Q i :=
      ⟨_, ar_decides h𝒩 hl hT hA hc, fun _ ↦ Iff.rfl⟩
  refine Decides.readsSeq (fun i ↦ decides_fix l (cs i) (Ts i) (As i)) h𝒩 ?_ ?_
  · simp only [fixTree, hQd]
    arith h𝒩 [hQ, hT, hF]
  · simp only [fixCodes, hQd, Set.mem_ofPred_eq]
    arith h𝒩 [hQ, hA]

/-- The fixed points of cuts at level `i` for lists of earlier heavy strings.
The cuts themselves still use all the tests. -/
def FixedOf (B : ℕ → ℕ → Finset ℕ → Prop) (F : ℕ → Finset ℕ → Set ℕ) (O : List ℕ → Finset ℕ)
    (R : ℕ → List ℕ → Set Str) (e : ℕ → ℕ) (i : ℕ) : Set ℕ :=
  {p | ∃ u τ, Full u ∧ u.length = i ∧ HeavyList O (prior i R) e i τ ∧
    B i 0 (cut B O R e u τ) ∧ p ∈ F i (cut B O R e u τ)}

/-- **The fixed points are arithmetical, uniformly in the tree.** -/
theorem _root_.TopologyByExample.Forcing.PointKept.ReadsSeq.ar_fixedOf {w : ℕ → ℕ → ℕ}
    {Os : ℕ → List ℕ → Finset ℕ} {Rs : ℕ → ℕ → List ℕ → Set Str} {es : ℕ → ℕ → ℕ}
    (h : ReadsSeq 𝒩 l Os Rs es w) (h𝒩 : ArithClosed 𝒩) {B : ℕ → ℕ → Finset ℕ → Prop}
    (hBA : Ar 𝒩 fun p : ℕ × ℕ × List ℕ ↦ B p.1 p.2.1 p.2.2.toFinset) {F : ℕ → Finset ℕ → Set ℕ}
    (hFA : Ar 𝒩 fun p : ℕ × List ℕ × ℕ ↦ p.2.2 ∈ F p.1 p.2.1.toFinset) :
    Ar 𝒩 fun p : ℕ × ℕ × ℕ ↦ p.2.2 ∈ FixedOf B F (Os p.1) (Rs p.1) (es p.1) p.2.1 := by
  classical
  obtain ⟨H, hH, hHh⟩ : ∃ H : ℕ × ℕ × ℕ × Str → Prop, Ar 𝒩 H ∧
    ∀ L i j σ, Heavy (Os L) (Rs L) (es L) i j σ ↔ H (L, i, j, σ) :=
      ⟨_, h.ar_heavy h𝒩, fun _ _ _ _ ↦ Iff.rfl⟩
  obtain ⟨Bl, hBl, hBb⟩ : ∃ Bl : ℕ × ℕ × List ℕ → Prop, Ar 𝒩 Bl ∧
    ∀ j n o, B j n (List.toFinset o) ↔ Bl (j, n, o) := ⟨_, hBA, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨F', hF', hFf⟩ : ∃ F' : ℕ × List ℕ × ℕ → Prop, Ar 𝒩 F' ∧
    ∀ i o p, p ∈ F i (List.toFinset o) ↔ F' (i, o, p) := ⟨_, hFA, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨D', hD', hDd⟩ : ∃ D' : (ℕ × List ℕ × List (Option Str)) × List ℕ → Prop, Ar 𝒩 D' ∧
    ∀ L u τ o, cut B (Os L) (Rs L) (es L) u τ = List.toFinset o ↔ D' ((L, u, τ), o) :=
      ⟨_, h.ar_cut h𝒩 hBA, fun _ _ _ _ ↦ Iff.rfl⟩
  have hU := ar_full h𝒩
  have : Ar 𝒩 fun p : ℕ × ℕ × ℕ ↦ ∃ (u : List ℕ) (τ : List (Option Str)), Full u ∧
      u.length = p.2.1 ∧ (τ.length = p.2.1 + 1 ∧ ∀ (j : ℕ) (σ : Str), τ[j]? = some (some σ) →
        j < p.2.1 ∧ H (p.1, p.2.1, j, σ)) ∧ ∃ o : List ℕ, D' ((p.1, u, τ), o) ∧
          Bl (p.2.1, 0, o) ∧ F' (p.2.1, o, p.2.2) := by
    arith h𝒩 [hH, hBl, hF', hD', hU]
  refine this.of_iff fun p ↦ exists_congr fun u ↦ exists_congr fun τ ↦ and_congr_right fun _ ↦
    and_congr_right fun _ ↦ ?_
  simp only [HeavyList, heavy_prior_iff, hHh]
  refine and_congr_right fun _ ↦ ?_
  simp only [← hDd, ← hBb, ← hFf]
  constructor
  · rintro ⟨o, h1, h2⟩
    rwa [h1]
  · exact fun h1 ↦ ⟨(cut B (Os p.1) (Rs p.1) (es p.1) u τ).toList, by rw [Finset.toList_toFinset],
      by rwa [Finset.toList_toFinset]⟩

end TopologyByExample.Forcing.PointKept
