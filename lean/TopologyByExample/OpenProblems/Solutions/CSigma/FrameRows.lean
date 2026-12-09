/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CSigma.FrameProfile

/-!
# Markers, private rows and the retained profiles

This file sets up the retained sub-dcpo of Chen and He (*Cσ-unique dcpos: intrinsic
characterizations and counterexamples*, arXiv:2609.40191, preprint, Section 6.3) over a
*coordinate system*: a countable complete lattice `A` with sequences `t e : ℕ → A` such that `t`
is monotone with `⨆ n, x ⊓ t n = x` for every `x`, every element below some `t n` is compact,
`t n ≤ e n ≠ ⊤`, and the `e n` are pairwise incomparable (Chen–He's Lemma 6.2 for the lattice
`Down(R)`; there the coordinate lattice is a frame, and of the frame law only the identity
`⨆ n, x ⊓ t n = x` is used here).

A *marker* profile has some coordinate equal to some `e i`. For a key `k = (q, H)` the *row*
`row k n` agrees with `q` off `H ∪ {priv k}`, equals `q ⊓ t n` on `H` and `t n` at the private
coordinate `priv k`. The retained profiles `Ret` are generated inductively from the markers by
adding all rows of retained endpoints `q`. Chen–He build the same set in stages and key rows by
triples `(a, H, q)` with `q ≤ a`, defining the row as the meet `q ∧ u_(a,H),n ∧ z`; when `q ≤ a`
this is our `row (q, H) n`, so we drop `a` from the key. `cert` assigns to each retained profile a
marker or row certificate.

The arXiv version of Chen–He (v1) was read directly.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.CSigma

open Profile

/-- A coordinate system for the profile construction. -/
structure CoordSystem (A : Type) [CompleteLattice A] where
  /-- The compact approximants of `⊤`. -/
  t : ℕ → A
  /-- The marker values. -/
  e : ℕ → A
  t_mono : Monotone t
  iSup_inf_t : ∀ x, ⨆ n, x ⊓ t n = x
  compact : ∀ n x, x ≤ t n → IsCompactElement x
  t_le_e : ∀ n, t n ≤ e n
  e_ne_top : ∀ n, e n ≠ ⊤
  e_anti : ∀ n m, e n ≤ e m → n = m

variable {A : Type} [CompleteLattice A]

namespace Profile

/-- Change one coordinate of a profile. -/
def update (f : Profile A) (r : ℕ) (v : A) : Profile A :=
  mk (Function.update f.val r v) (insert r (supp f.val)) (f.property.insert r) fun s hs ↦ by
    by_cases h : s = r
    · exact Or.inl h
    · rw [Function.update_of_ne h] at hs
      exact Or.inr hs

theorem update_val (f : Profile A) (r : ℕ) (v : A) (s : ℕ) :
    (f.update r v).val s = Function.update f.val r v s := rfl

/-- The profile with value `v` at `r` and `⊤` elsewhere. -/
def single (r : ℕ) (v : A) : Profile A :=
  mk (fun s ↦ if s = r then v else ⊤) {r} (finite_singleton r) fun s hs ↦ by
    by_contra h
    have h' : s ≠ r := h
    simp [h'] at hs

theorem single_val (r : ℕ) (v : A) (s : ℕ) :
    (single r v).val s = if s = r then v else ⊤ := rfl

end Profile

namespace CoordSystem

variable (C : CoordSystem A)

theorem iSup_t : ⨆ n, C.t n = ⊤ := by
  simpa using C.iSup_inf_t ⊤

theorem t_ne_top (n : ℕ) : C.t n ≠ ⊤ := fun h ↦
  C.e_ne_top n (top_le_iff.1 (h ▸ C.t_le_e n))

variable [Countable A]

/-- The values of the row `row k n`. -/
noncomputable def rowFun (k : Key A) (n : ℕ) : ℕ → A := fun s ↦
  if s = priv k then C.t n else if s ∈ k.2 then k.1.val s ⊓ C.t n else k.1.val s

/-- The private row of the key `k` at level `n`. -/
noncomputable def row (k : Key A) (n : ℕ) : Profile A :=
  Profile.mk (C.rowFun k n) (insert (priv k) (supp k.1.val ∪ ↑k.2))
    ((k.1.property.union k.2.finite_toSet).insert _) fun s hs ↦ by
    unfold rowFun at hs
    by_cases h : s = priv k
    · exact Or.inl h
    by_cases hH : s ∈ k.2
    · exact Or.inr (Or.inr hH)
    · simp only [h, hH] at hs
      exact Or.inr (Or.inl hs)

theorem row_priv (k : Key A) (n : ℕ) : (C.row k n).val (priv k) = C.t n := by
  change C.rowFun k n _ = _
  simp [rowFun]

theorem row_of_mem (k : Key A) (n : ℕ) {s : ℕ} (hs : s ∈ k.2) :
    (C.row k n).val s = k.1.val s ⊓ C.t n := by
  have : s ≠ priv k := fun h ↦ priv_notMem k (h ▸ hs)
  change C.rowFun k n s = _
  simp [rowFun, this, hs]

theorem row_of_notMem (k : Key A) (n : ℕ) {s : ℕ} (hs : s ∉ k.2) (hp : s ≠ priv k) :
    (C.row k n).val s = k.1.val s := by
  change C.rowFun k n s = _
  simp [rowFun, hs, hp]

theorem row_le (k : Key A) (n : ℕ) : C.row k n ≤ k.1 := by
  intro s
  by_cases hp : s = priv k
  · subst hp; rw [val_priv]; exact le_top
  by_cases hs : s ∈ k.2
  · rw [C.row_of_mem k n hs]; exact inf_le_left
  · rw [C.row_of_notMem k n hs hp]

theorem row_mono (k : Key A) : Monotone (C.row k) := by
  intro n m hnm s
  by_cases hp : s = priv k
  · subst hp; rw [row_priv, row_priv]; exact C.t_mono hnm
  by_cases hs : s ∈ k.2
  · rw [C.row_of_mem k n hs, C.row_of_mem k m hs]; exact inf_le_inf_left _ (C.t_mono hnm)
  · rw [C.row_of_notMem k n hs hp, C.row_of_notMem k m hs hp]

/-- The rows of `k` increase to the endpoint `k.1` (Chen–He, Lemma 6.6). -/
theorem iSup_row (k : Key A) (s : ℕ) : ⨆ n, (C.row k n).val s = k.1.val s := by
  by_cases hp : s = priv k
  · subst hp; simp only [row_priv, val_priv, C.iSup_t]
  by_cases hs : s ∈ k.2
  · simp only [C.row_of_mem k _ hs, C.iSup_inf_t]
  · simp only [C.row_of_notMem k _ hs hp, iSup_const]

/-- The retained profiles: markers, and rows of retained endpoints. -/
inductive Ret : Profile A → Prop
  | marker {f : Profile A} (s i : ℕ) (h : f.val s = C.e i) : Ret f
  | row (k : Key A) (hk : Ret k.1) (n : ℕ) : Ret (C.row k n)

/-- The retained set: `⊥` and the retained profiles. -/
def retained : Set (WithBot (Profile A)) := {x | ∀ f : Profile A, x = ↑f → C.Ret f}

theorem bot_mem_retained : (⊥ : WithBot (Profile A)) ∈ C.retained := fun _ h ↦
  absurd h.symm WithBot.coe_ne_bot

theorem coe_mem_retained {f : Profile A} : (f : WithBot (Profile A)) ∈ C.retained ↔ C.Ret f :=
  ⟨fun h ↦ h f rfl, fun h _ hg ↦ WithBot.coe_inj.1 hg ▸ h⟩

/-- A retained profile is not the top profile. -/
theorem Ret.exists_ne_top {f : Profile A} (hf : C.Ret f) : ∃ s, f.val s ≠ ⊤ := by
  cases hf with
  | marker s i h => exact ⟨s, h ▸ C.e_ne_top i⟩
  | row k _ n => exact ⟨priv k, by rw [row_priv]; exact C.t_ne_top n⟩

/-- The certificate of a point: `(true, s)` for a marker at `s`, `(false, priv k)` for a row
of the key `k`. -/
noncomputable def cert (x : WithBot (Profile A)) : Bool × ℕ := by
  classical exact
  if h : ∃ s, ∃ f : Profile A, x = ↑f ∧ ∃ i, f.val s = C.e i then (true, Classical.choose h)
  else if h' : ∃ k : Key A, ∃ n, x = ↑(C.row k n) ∧ C.Ret k.1 then
    (false, priv (Classical.choose h'))
  else (false, 0)

/-- Certificates of retained profiles lie in the support and certify what they say. -/
theorem cert_spec {f : Profile A} (hf : C.Ret f) :
    (C.cert f).2 ∈ supp f.val ∧ ((C.cert f).1 = true → ∃ i, f.val (C.cert f).2 = C.e i) ∧
      ((C.cert f).1 = false → ∃ k n, priv k = (C.cert f).2 ∧ f = C.row k n ∧ C.Ret k.1) := by
  classical
  unfold cert
  split_ifs with h h'
  · obtain ⟨g, hg, i, hi⟩ := Classical.choose_spec h
    obtain rfl := WithBot.coe_inj.1 hg
    exact ⟨fun h0 ↦ C.e_ne_top i (hi ▸ h0), fun _ ↦ ⟨i, hi⟩, fun h ↦ by simp at h⟩
  · obtain ⟨n, hn, hk⟩ := Classical.choose_spec h'
    have hn' := WithBot.coe_inj.1 hn
    refine ⟨?_, fun h ↦ by simp at h, fun _ ↦ ⟨_, n, rfl, hn', hk⟩⟩
    have hv := C.row_priv (Classical.choose h') n
    rw [← hn'] at hv
    change f.val (priv _) ≠ ⊤
    rw [hv]
    exact C.t_ne_top n
  · exfalso
    cases hf with
    | marker s i hs => exact h ⟨s, _, rfl, i, hs⟩
    | row k hk n => exact h' ⟨k, n, rfl, hk⟩

end CoordSystem

end TopologyByExample.OpenProblems.Solutions.CSigma
