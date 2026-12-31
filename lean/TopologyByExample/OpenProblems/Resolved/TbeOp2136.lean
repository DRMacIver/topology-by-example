/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
import Mathlib.MeasureTheory.Constructions.Polish.Basic
import Mathlib.Topology.MetricSpace.Polish
import Mathlib.Topology.Baire.BaireMeasurable
import Mathlib.Topology.Baire.CompleteMetrizable

/-!
# There is no universal `F_{σδ}`-ideal on `ℕ`

We disprove `HrusakMezaUniversalFSigmaDeltaIdeal`. The argument specialises Zhenyu Sun,
*Universal ideals and positive Borel complexity* (<https://hexagonmath.org/pdf/2612.01089v1>),
Theorem A.

A *positive formula* on subsets of `ℕ` is built from membership tests by countable disjunctions
and countable conjunctions. By a positive version of Lusin's separation theorem, the complement of
a Borel ideal `I` is defined by one such formula `φ`. The same formula then describes all traces
of `I` along injections. On the other hand, from the tree of subformulas of `φ` one builds an
`F_{σδ}`-ideal on the tree `ω^{<ω}`: finite unions of sets whose splitting nodes carry strictly
decreasing labels, containing no infinite chain. A Baire category induction over the subformulas
shows that a positive formula true on all branches is true on some member of this ideal. Hence
this ideal is not a trace of `I`.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Filter Topology TopologicalSpace Relation
open TopologyByExample TopologyByExample.OpenProblems.QagtPartQ2

namespace TopologyByExample.OpenProblems.Resolved.TbeOp2136

/-! ### Initial segments of sequences -/

/-- The initial segment of length `n` of a sequence. -/
private def pre (x : ℕ → ℕ) (n : ℕ) : List ℕ := (List.range n).map x

/-- The finite sequence `s` is an initial segment of `x`. -/
private def Pref (s : List ℕ) (x : ℕ → ℕ) : Prop := pre x s.length = s

private theorem length_pre (x : ℕ → ℕ) (n : ℕ) : (pre x n).length = n := by simp [pre]

private theorem pre_succ (x : ℕ → ℕ) (n : ℕ) : pre x (n + 1) = pre x n ++ [x n] := by
  simp [pre, List.range_succ]

private theorem pref_pre (x : ℕ → ℕ) (n : ℕ) : Pref (pre x n) x := by
  unfold Pref
  rw [length_pre]

private theorem pref_iff (s : List ℕ) (x : ℕ → ℕ) :
    Pref s x ↔ ∀ (i : ℕ) (h : i < s.length), x i = s[i] := by
  constructor
  · intro hs i h
    have e : (pre x s.length)[i]'(by rwa [length_pre]) = s[i] := List.getElem_of_eq hs _
    simpa [pre] using e
  · intro h
    refine List.ext_getElem (length_pre _ _) fun i _ h2 => ?_
    simpa [pre] using h i h2

private theorem pref_snoc (s : List ℕ) (i : ℕ) (x : ℕ → ℕ) :
    Pref (s ++ [i]) x ↔ Pref s x ∧ x s.length = i := by
  unfold Pref
  rw [List.length_append, List.length_singleton, pre_succ]
  constructor
  · intro h
    obtain ⟨h1, h2⟩ := List.append_inj h (length_pre _ _)
    exact ⟨h1, by simpa using h2⟩
  · rintro ⟨h1, h2⟩
    rw [h1, h2]

private theorem pre_prefix (x : ℕ → ℕ) {m n : ℕ} (h : m ≤ n) : pre x m <+: pre x n := by
  induction n, h using Nat.le_induction with
  | base => exact List.prefix_rfl
  | succ n _ ih =>
    rw [pre_succ]
    exact ih.trans (List.prefix_append _ _)

private theorem pref_mono {s t : List ℕ} (h : s <+: t) {x : ℕ → ℕ} (ht : Pref t x) :
    Pref s x := by
  rw [pref_iff] at ht ⊢
  intro i hi
  rw [ht i (hi.trans_le h.length_le), h.getElem hi]

private theorem exists_pref (s : List ℕ) : ∃ x, Pref s x := by
  refine ⟨fun i => s.getD i 0, (pref_iff _ _).2 fun i hi => ?_⟩
  simp [List.getD_eq_getElem?_getD, hi]

private theorem isOpen_pref (s : List ℕ) : IsOpen {x | Pref s x} := by
  have : {x | Pref s x} = ⋂ i : Fin s.length, (fun x : ℕ → ℕ => x i) ⁻¹' {s[i]} := by
    ext x
    simp only [mem_ofPred_eq, pref_iff, mem_iInter, mem_preimage, mem_singleton_iff]
    exact ⟨fun h i => h i i.isLt, fun h i hi => h ⟨i, hi⟩⟩
  rw [this]
  exact isOpen_iInter_of_finite fun i =>
    (isOpen_discrete _).preimage (continuous_apply _)

private theorem isClosed_pref (s : List ℕ) : IsClosed {x | Pref s x} := by
  have : {x | Pref s x} = ⋂ i : Fin s.length, (fun x : ℕ → ℕ => x i) ⁻¹' {s[i]} := by
    ext x
    simp only [mem_ofPred_eq, pref_iff, mem_iInter, mem_preimage, mem_singleton_iff]
    exact ⟨fun h i => h i i.isLt, fun h i hi => h ⟨i, hi⟩⟩
  rw [this]
  exact isClosed_iInter fun i => (isClosed_discrete _).preimage (continuous_apply _)

private theorem exists_pre_subset {U : Set (ℕ → ℕ)} (hU : IsOpen U) {x : ℕ → ℕ}
    (hx : x ∈ U) : ∃ n, ∀ m, n ≤ m → ∀ y, Pref (pre x m) y → y ∈ U := by
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 hU x hx
  refine ⟨I.sup id + 1, fun m hm y hy => hsub fun i hi => ?_⟩
  have hil : i < m := lt_of_lt_of_le (Nat.lt_succ_of_le (Finset.le_sup (f := id) hi)) hm
  have := (pref_iff _ _).1 hy i (by rwa [length_pre])
  have e : y i = x i := by simpa [pre] using this
  rw [e]
  exact (hu i hi).2

/-! ### Positive formulas and positive separation -/

/-- Positive formulas in countably many variables. -/
private inductive Fm : Type
  | atom (n : ℕ) : Fm
  | sup (f : ℕ → Fm) : Fm
  | inf (f : ℕ → Fm) : Fm

/-- Truth of a positive formula on a set of natural numbers. -/
private def Ev (B : Set ℕ) : Fm → Prop
  | .atom n => n ∈ B
  | .sup f => ∃ i, Ev B (f i)
  | .inf f => ∀ i, Ev B (f i)

private theorem Ev.mono {B C : Set ℕ} (h : B ⊆ C) : ∀ φ : Fm, Ev B φ → Ev C φ
  | .atom _, hφ => h hφ
  | .sup f, ⟨i, hi⟩ => ⟨i, Ev.mono h (f i) hi⟩
  | .inf f, hφ => fun i => Ev.mono h (f i) (hφ i)

/-- The set coded by a point of Cantor space. -/
private def st (c : ℕ → Bool) : Set ℕ := {m | c m = true}

private theorem separation (f g : (ℕ → ℕ) → (ℕ → Bool)) (hf : Continuous f)
    (hg : Continuous g) (hd : ∀ x y, ∃ m, f x m = true ∧ g y m = false) :
    ∃ φ : Fm, (∀ x, Ev (st (f x)) φ) ∧ (∀ y, ¬ Ev (st (g y)) φ) := by
  let Sep : List ℕ × List ℕ → Prop := fun p =>
    ∃ φ : Fm, (∀ x, Pref p.fst x → Ev (st (f x)) φ) ∧ (∀ y, Pref p.snd y → ¬ Ev (st (g y)) φ)
  have step : ∀ p : List ℕ × List ℕ, ¬ Sep p →
      ∃ q : ℕ × ℕ, ¬ Sep (p.fst ++ [q.fst], p.snd ++ [q.snd]) := by
    intro p hp
    by_contra hc
    push Not at hc
    choose φ hφ using fun i j => hc (i, j)
    refine hp ⟨.sup fun i => .inf fun j => φ i j, fun x hx => ?_, fun y hy => ?_⟩
    · exact ⟨x p.fst.length, fun j => (hφ _ j).left x ((pref_snoc _ _ _).2 ⟨hx, rfl⟩)⟩
    · rintro ⟨i, hi⟩
      exact (hφ i (y p.snd.length)).right y ((pref_snoc _ _ _).2 ⟨hy, rfl⟩) (hi _)
  by_contra hns
  have h0 : ¬ Sep ([], []) := fun ⟨φ, h1, h2⟩ =>
    hns ⟨φ, fun x => h1 x rfl, fun y => h2 y rfl⟩
  choose nx hnx using step
  let seq : ℕ → {p : List ℕ × List ℕ // ¬ Sep p} := fun n =>
    Nat.rec ⟨([], []), h0⟩ (fun _ q => ⟨_, hnx q.val q.property⟩) n
  let x : ℕ → ℕ := fun n => (nx (seq n).val (seq n).property).fst
  let y : ℕ → ℕ := fun n => (nx (seq n).val (seq n).property).snd
  have hseq : ∀ n, (seq n).val = (pre x n, pre y n) := by
    intro n
    induction n with
    | zero => rfl
    | succ n ih =>
      have e : (seq (n + 1)).val = ((seq n).val.fst ++ [x n], (seq n).val.snd ++ [y n]) := rfl
      rw [e, pre_succ, pre_succ, ih]
  obtain ⟨m, hm1, hm2⟩ := hd x y
  have o1 : IsOpen {z | f z m = true} :=
    (isOpen_discrete {true}).preimage ((continuous_apply m).comp hf)
  have o2 : IsOpen {z | g z m = false} :=
    (isOpen_discrete {false}).preimage ((continuous_apply m).comp hg)
  obtain ⟨n1, h1⟩ := exists_pre_subset o1 (x := x) hm1
  obtain ⟨n2, h2⟩ := exists_pre_subset o2 (x := y) hm2
  apply (seq (max n1 n2)).property
  rw [hseq]
  refine ⟨.atom m, fun z hz => h1 _ (le_max_left _ _) z hz, fun z hz hc => ?_⟩
  have a : g z m = false := h2 _ (le_max_right _ _) z hz
  have b : g z m = true := hc
  rw [a] at b
  exact Bool.false_ne_true b

/-! ### Subformulas -/

/-- The immediate subformula relation. -/
private inductive Ch : Fm → Fm → Prop
  | sup (f : ℕ → Fm) (i : ℕ) : Ch (f i) (.sup f)
  | inf (f : ℕ → Fm) (i : ℕ) : Ch (f i) (.inf f)

private theorem wf_ch : WellFounded Ch := by
  refine ⟨fun a => ?_⟩
  induction a with
  | atom n => exact ⟨_, fun y h => by cases h⟩
  | sup f ih =>
    refine ⟨_, fun y h => ?_⟩
    cases h with
    | sup _ i => exact ih i
  | inf f ih =>
    refine ⟨_, fun y h => ?_⟩
    cases h with
    | inf _ i => exact ih i

/-- The subformula at a path. -/
private def subf : Fm → List ℕ → Fm
  | φ, [] => φ
  | .atom n, _ :: _ => .atom n
  | .sup f, i :: p => subf (f i) p
  | .inf f, i :: p => subf (f i) p

private theorem exists_subf {ψ φ : Fm} (h : ReflTransGen Ch ψ φ) : ∃ p, subf φ p = ψ := by
  induction h with
  | refl => exact ⟨[], by simp [subf]⟩
  | tail _ hbc ih =>
    obtain ⟨p, hp⟩ := ih
    cases hbc with
    | sup f i => exact ⟨i :: p, by simpa [subf] using hp⟩
    | inf f i => exact ⟨i :: p, by simpa [subf] using hp⟩

/-- The label of level `n` of the tree: every subformula occurs infinitely often. -/
private def lab (φ : Fm) (n : ℕ) : Fm := subf φ (Denumerable.ofNat (List ℕ) n.unpair.1)

private theorem exists_lab {ψ φ : Fm} (h : ReflTransGen Ch ψ φ) (k : ℕ) :
    ∃ n, k ≤ n ∧ lab φ n = ψ := by
  obtain ⟨p, hp⟩ := exists_subf h
  refine ⟨Nat.pair (Encodable.encode p) k, Nat.right_le_pair _ _, ?_⟩
  simp [lab, hp]

/-! ### The ideal on the tree -/

/-- `A` splits at the node `t`. -/
private def Split (A : Set (List ℕ)) (t : List ℕ) : Prop :=
  ∃ i j, i ≠ j ∧ (∃ a ∈ A, t ++ [i] <+: a) ∧ (∃ b ∈ A, t ++ [j] <+: b)

private theorem Split.mono {A B : Set (List ℕ)} (h : A ⊆ B) {t : List ℕ} :
    Split A t → Split B t := by
  rintro ⟨i, j, hij, ⟨a, ha, hai⟩, ⟨b, hb, hbj⟩⟩
  exact ⟨i, j, hij, ⟨a, h ha, hai⟩, ⟨b, h hb, hbj⟩⟩

/-- The labels of the splitting nodes of `A` strictly decrease along extensions. -/
private def Ctl (φ : Fm) (A : Set (List ℕ)) : Prop :=
  ∀ t t' : List ℕ, t <+: t' → t ≠ t' → Split A t → Split A t' →
    TransGen Ch (lab φ t'.length) (lab φ t.length)

private theorem Ctl.mono {φ : Fm} {A B : Set (List ℕ)} (h : A ⊆ B) (hB : Ctl φ B) :
    Ctl φ A :=
  fun t t' h1 h2 h3 h4 => hB t t' h1 h2 (h3.mono h) (h4.mono h)

/-- A set of pairwise comparable nodes. -/
private def Chn (C : Set (List ℕ)) : Prop := ∀ a ∈ C, ∀ b ∈ C, a <+: b ∨ b <+: a

/-- `A` contains no infinite chain. -/
private def NoChain (A : Set (List ℕ)) : Prop := ∀ C ⊆ A, Chn C → C.Finite

/-- `A` is a finite union of controlled sets. -/
private def InH (φ : Fm) (A : Set (List ℕ)) : Prop :=
  ∃ (k : ℕ) (C : Fin k → Set (List ℕ)), (∀ i, Ctl φ (C i)) ∧ A = ⋃ i, C i

/-- The ideal on the tree. -/
private def Small (φ : Fm) (A : Set (List ℕ)) : Prop := InH φ A ∧ NoChain A

private theorem inH_of_ctl {φ : Fm} {A : Set (List ℕ)} (h : Ctl φ A) : InH φ A :=
  ⟨1, fun _ => A, fun _ => h, (iUnion_const A).symm⟩

private theorem ctl_of_subsingleton (φ : Fm) {A : Set (List ℕ)} (h : A.Subsingleton) :
    Ctl φ A := by
  intro t _ _ _ ⟨i, j, hij, ⟨a, ha, hai⟩, ⟨b, hb, hbj⟩⟩ _
  obtain rfl := h ha hb
  have := (List.prefix_of_prefix_length_le hai hbj (by simp)).eq_of_length (by simp)
  exact absurd (by simpa using this) hij

private theorem small_mono {φ : Fm} {A B : Set (List ℕ)} (h : A ⊆ B) (hB : Small φ B) :
    Small φ A := by
  obtain ⟨⟨k, C, hC, rfl⟩, hn⟩ := hB
  refine ⟨⟨k, fun i => C i ∩ A, fun i => (hC i).mono inter_subset_left, ?_⟩,
    fun D hD => hn D (hD.trans h)⟩
  rw [← iUnion_inter]
  exact (inter_eq_right.2 h).symm

private theorem small_union {φ : Fm} {A B : Set (List ℕ)} (hA : Small φ A) (hB : Small φ B) :
    Small φ (A ∪ B) := by
  obtain ⟨⟨k, C, hC, hCA⟩, hnA⟩ := hA
  obtain ⟨⟨l, D, hD, hDB⟩, hnB⟩ := hB
  refine ⟨⟨k + l, Fin.append C D, fun i => ?_, ?_⟩, fun E hE hch => ?_⟩
  · refine Fin.addCases (fun i => ?_) (fun i => ?_) i
    · rw [Fin.append_left]
      exact hC i
    · rw [Fin.append_right]
      exact hD i
  · rw [hCA, hDB]
    ext a
    simp only [mem_union, mem_iUnion]
    constructor
    · rintro (⟨i, hi⟩ | ⟨i, hi⟩)
      · exact ⟨Fin.castAdd l i, by rwa [Fin.append_left]⟩
      · exact ⟨Fin.natAdd k i, by rwa [Fin.append_right]⟩
    · rintro ⟨i, hi⟩
      revert hi
      refine Fin.addCases (fun i hi => ?_) (fun i hi => ?_) i
      · rw [Fin.append_left] at hi
        exact Or.inl ⟨i, hi⟩
      · rw [Fin.append_right] at hi
        exact Or.inr ⟨i, hi⟩
  · have h1 : (E ∩ A).Finite := hnA _ inter_subset_right
      fun a ha b hb => hch a ha.1 b hb.1
    have h2 : (E ∩ B).Finite := hnB _ inter_subset_right
      fun a ha b hb => hch a ha.1 b hb.1
    refine (h1.union h2).subset fun a ha => ?_
    rcases hE ha with h | h
    · exact Or.inl ⟨ha, h⟩
    · exact Or.inr ⟨ha, h⟩

private theorem small_of_subsingleton (φ : Fm) {A : Set (List ℕ)} (h : A.Subsingleton) :
    Small φ A :=
  ⟨inH_of_ctl (ctl_of_subsingleton φ h), fun _ hC _ => h.finite.subset hC⟩

private theorem chn_infinite_iff {C : Set (List ℕ)} (h : Chn C) :
    C.Infinite ↔ ∀ n, ∃ a ∈ C, n ≤ a.length := by
  constructor
  · intro hi n
    by_contra hc
    push Not at hc
    apply hi
    refine Set.Finite.of_finite_image (f := List.length)
      ((finite_Iio n).subset ?_) fun a ha b hb e => ?_
    · rintro _ ⟨a, ha, rfl⟩
      exact hc a ha
    · rcases h a ha b hb with hp | hp
      · exact hp.eq_of_length e
      · exact (hp.eq_of_length e.symm).symm
  · intro hl hf
    obtain ⟨m, hm⟩ := (hf.image List.length).bddAbove
    obtain ⟨a, ha, hal⟩ := hl (m + 1)
    have := hm (mem_image_of_mem List.length ha)
    omega

private theorem chn_branch (x : ℕ → ℕ) : Chn {t | Pref t x} := by
  intro a ha b hb
  have ha' : pre x a.length = a := ha
  have hb' : pre x b.length = b := hb
  rcases le_total a.length b.length with h | h
  · left
    have := pre_prefix x h
    rwa [ha', hb'] at this
  · right
    have := pre_prefix x h
    rwa [ha', hb'] at this

private theorem branch_infinite (x : ℕ → ℕ) : {t | Pref t x}.Infinite :=
  (chn_infinite_iff (chn_branch x)).2 fun n => ⟨pre x n, pref_pre x n, (length_pre x n).ge⟩

private theorem exists_diverge {a : List ℕ} {x : ℕ → ℕ} (h : ¬ Pref a x) :
    ∃ m j, j ≠ x m ∧ pre x m ++ [j] <+: a := by
  classical
  rw [pref_iff] at h
  push Not at h
  have hex : ∃ m, ∃ hm : m < a.length, x m ≠ a[m] := h
  obtain ⟨hm, hne⟩ := Nat.find_spec hex
  refine ⟨Nat.find hex, a[Nat.find hex], hne.symm, ?_⟩
  have htake : pre x (Nat.find hex) = a.take (Nat.find hex) := by
    refine List.ext_getElem (by simp [length_pre, hm.le]) fun i h1 _ => ?_
    have hi : i < Nat.find hex := by rwa [length_pre] at h1
    have := Nat.find_min hex hi
    push Not at this
    simpa [pre] using this (hi.trans hm)
  rw [htake, List.take_append_getElem hm]
  exact List.take_prefix _ _

/-- An infinite chain in a member of `InH` yields a cone on which the set is an infinite chain. -/
private theorem exists_cone {φ : Fm} {A C : Set (List ℕ)} (hA : InH φ A) (hCA : C ⊆ A)
    (hch : Chn C) (hinf : C.Infinite) :
    ∃ v : List ℕ, Chn (A ∩ {a | v <+: a}) ∧ (A ∩ {a | v <+: a}).Infinite := by
  have hlong := (chn_infinite_iff hch).1 hinf
  choose d hdC hdl using fun n => hlong (n + 1)
  let x : ℕ → ℕ := fun n => (d n)[n]'(hdl n)
  have hCx : ∀ c ∈ C, Pref c x := by
    intro c hc
    rw [pref_iff]
    intro i hi
    have hid : i < (d i).length := hdl i
    change (d i)[i] = c[i]
    rcases hch (d i) (hdC i) c hc with hp | hp
    · exact hp.getElem hid
    · exact (hp.getElem hi).symm
  have hdx : ∀ n m, n < m → pre x n ++ [x n] <+: d m := by
    intro n m hnm
    rw [← pre_succ]
    have h1 : pre x (d m).length = d m := hCx _ (hdC m)
    have h2 := pre_prefix x (show n + 1 ≤ (d m).length from hnm.trans_le
      (Nat.le_of_succ_le (hdl m)))
    rwa [h1] at h2
  have hfin : {n | Split A (pre x n)}.Finite := by
    by_contra hN
    obtain ⟨k, Cs, hCs, rfl⟩ := hA
    let M : Fin k → Set ℕ := fun i => {n | ∃ a ∈ Cs i, ∃ j, j ≠ x n ∧ pre x n ++ [j] <+: a}
    have hM : ∃ i, (M i).Infinite := by
      by_contra hc
      push Not at hc
      refine hN ((finite_iUnion hc).subset fun n hn => ?_)
      obtain ⟨i, j, hij, ⟨a, ha, hai⟩, ⟨b, hb, hbj⟩⟩ := hn
      rw [mem_iUnion]
      by_cases hi : i = x n
      · obtain ⟨l, hl⟩ := mem_iUnion.1 hb
        exact ⟨l, b, hl, j, fun e => hij (hi.trans e.symm), hbj⟩
      · obtain ⟨l, hl⟩ := mem_iUnion.1 ha
        exact ⟨l, a, hl, i, hi, hai⟩
    obtain ⟨i, hi⟩ := hM
    have hsplit : ∀ n ∈ M i, Split (Cs i) (pre x n) := by
      intro n hn
      obtain ⟨a, ha, j, hj, hja⟩ := hn
      obtain ⟨m, hm, hnm⟩ := hi.exists_gt n
      obtain ⟨b, hb, j', _, hjb⟩ := hm
      refine ⟨j, x n, hj, ⟨a, ha, hja⟩, b, hb, ?_⟩
      rw [← pre_succ]
      exact (pre_prefix x hnm).trans ((List.prefix_append _ _).trans hjb)
    obtain ⟨_, ⟨n, hn, rfl⟩, hmin⟩ := (wf_ch.transGen).has_min
      ((fun n => lab φ (pre x n).length) '' M i) (hi.nonempty.image _)
    obtain ⟨m, hm, hnm⟩ := hi.exists_gt n
    refine hmin _ (mem_image_of_mem _ hm) (hCs i _ _ (pre_prefix x hnm.le) (fun e => ?_)
      (hsplit n hn) (hsplit m hm))
    have := congrArg List.length e
    rw [length_pre, length_pre] at this
    omega
  obtain ⟨N, hN⟩ := hfin.bddAbove
  let v := pre x (N + 1)
  have hsub : A ∩ {a | v <+: a} ⊆ {t | Pref t x} := by
    rintro a ⟨ha, hva⟩
    by_contra hc
    obtain ⟨m, j, hj, hja⟩ := exists_diverge hc
    have hm : N + 1 ≤ m := by
      by_contra hlt
      have h1 : pre x (m + 1) <+: a := (pre_prefix x (by omega)).trans hva
      rw [pre_succ] at h1
      have := (List.prefix_of_prefix_length_le hja h1 (by simp)).eq_of_length (by simp)
      exact hj (by simpa using this)
    have : Split A (pre x m) :=
      ⟨j, x m, hj, ⟨a, ha, hja⟩, d (m + 1), hCA (hdC _), hdx m (m + 1) (Nat.lt_succ_self _)⟩
    have := hN this
    omega
  refine ⟨v, fun a ha b hb => chn_branch x a (hsub ha) b (hsub hb), ?_⟩
  refine (chn_infinite_iff fun a ha b hb => chn_branch x a (hsub ha) b (hsub hb)).2 fun n => ?_
  have hl : max n (N + 1) ≤ (d (max n (N + 1))).length := Nat.le_of_succ_le (hdl _)
  refine ⟨d (max n (N + 1)), ⟨hCA (hdC _), ?_⟩, (le_max_left _ _).trans hl⟩
  have h1 : pre x (d (max n (N + 1))).length = d (max n (N + 1)) := hCx _ (hdC _)
  have h2 := pre_prefix x ((le_max_right n (N + 1)).trans hl)
  rwa [h1] at h2

/-! ### Complexity of the ideal -/

private def enc : List ℕ ≃ ℕ := Denumerable.eqv (List ℕ)

/-- The set of nodes coded by a point of Cantor space. -/
private def nodes (c : ℕ → Bool) : Set (List ℕ) := {t | c (enc t) = true}

private theorem isClopen_mem (t : List ℕ) : IsClopen {c : ℕ → Bool | t ∈ nodes c} :=
  (isClopen_discrete {true}).preimage (continuous_apply (enc t))

private theorem isOpen_split (t : List ℕ) : IsOpen {c : ℕ → Bool | Split (nodes c) t} := by
  have : {c : ℕ → Bool | Split (nodes c) t} = ⋃ (i : ℕ) (j : ℕ) (_ : i ≠ j),
      (⋃ (a : List ℕ) (_ : t ++ [i] <+: a), {c | a ∈ nodes c}) ∩
        (⋃ (b : List ℕ) (_ : t ++ [j] <+: b), {c | b ∈ nodes c}) := by
    ext c
    simp only [Split, mem_ofPred_eq, mem_iUnion, mem_inter_iff, exists_prop, and_comm]
  rw [this]
  exact isOpen_iUnion fun _ => isOpen_iUnion fun _ => isOpen_iUnion fun _ =>
    (isOpen_iUnion fun a => isOpen_iUnion fun _ => (isClopen_mem a).2).inter
      (isOpen_iUnion fun a => isOpen_iUnion fun _ => (isClopen_mem a).2)

private theorem isClosed_ctl (φ : Fm) : IsClosed {c : ℕ → Bool | Ctl φ (nodes c)} := by
  simp only [Ctl, ofPred_forall]
  refine isClosed_iInter fun t => isClosed_iInter fun t' => isClosed_iInter fun _ =>
    isClosed_iInter fun _ => ?_
  by_cases h : TransGen Ch (lab φ t'.length) (lab φ t.length)
  · simp only [h, imp_true_iff, ofPred_true]
    exact isClosed_univ
  · have key : IsClosed ({c : ℕ → Bool | Split (nodes c) t} ∩ {c | Split (nodes c) t'})ᶜ :=
      ((isOpen_split t).inter (isOpen_split t')).isClosed_compl
    convert key using 1
    ext c
    simp [h, imp_iff_not_or]

private theorem isFSigma_iUnion {X ι : Type*} [TopologicalSpace X] [Countable ι] [Nonempty ι]
    (E : ι → Set X) (hE : ∀ i, IsClosed (E i)) : IsFSigmaSet (⋃ i, E i) := by
  obtain ⟨u, hu⟩ := exists_surjective_nat ι
  exact ⟨fun n => E (u n), fun n => hE _, (hu.iUnion_comp E).symm⟩

private theorem isFSigmaDelta_small (φ : Fm) :
    IsFSigmaDeltaSet {c : ℕ → Bool | Small φ (nodes c)} := by
  let H : ℕ → Set (ℕ → Bool) := fun k =>
    (fun (d : Fin k → ℕ → Bool) m => decide (∃ i, d i m = true)) ''
      {d | ∀ i, Ctl φ (nodes (d i))}
  have hHc : ∀ k, IsClosed (H k) := by
    intro k
    refine (IsCompact.image (IsClosed.isCompact ?_) ?_).isClosed
    · rw [ofPred_forall]
      exact isClosed_iInter fun i => (isClosed_ctl φ).preimage
        (continuous_apply (A := fun _ : Fin k => ℕ → Bool) i)
    · refine continuous_pi fun m => ?_
      have h1 : Continuous fun d : Fin k → ℕ → Bool => fun i => d i m :=
        continuous_pi fun i => (continuous_apply m).comp (continuous_apply i)
      exact (continuous_of_discreteTopology
        (f := fun e : Fin k → Bool => decide (∃ i, e i = true))).comp h1
  have hH : ∀ c, InH φ (nodes c) ↔ ∃ k, c ∈ H k := by
    intro c
    classical
    constructor
    · rintro ⟨k, C, hC, e⟩
      refine ⟨k, fun i m => decide (enc.symm m ∈ C i), fun i => ?_, ?_⟩
      · have : nodes (fun m => decide (enc.symm m ∈ C i)) = C i := by
          ext t
          simp [nodes]
        rw [this]
        exact hC i
      · funext m
        have : c m = true ↔ enc.symm m ∈ ⋃ i, C i := by
          rw [← e]
          simp [nodes]
        rw [mem_iUnion] at this
        rw [Bool.eq_iff_iff, this]
        simp
    · rintro ⟨k, d, hd, rfl⟩
      refine ⟨k, fun i => nodes (d i), hd, ?_⟩
      ext t
      simp [nodes]
  let cone : List ℕ → (ℕ → Bool) → Set (List ℕ) := fun v c => nodes c ∩ {a | v <+: a}
  let Bad : List ℕ → Set (ℕ → Bool) := fun v => {c | Chn (cone v c) ∧ (cone v c).Infinite}
  have hchar : ∀ c, Small φ (nodes c) ↔ InH φ (nodes c) ∧ ∀ v, c ∉ Bad v := by
    intro c
    constructor
    · rintro ⟨h1, h2⟩
      exact ⟨h1, fun v hv => hv.2 (h2 _ inter_subset_left hv.1)⟩
    · rintro ⟨h1, h2⟩
      refine ⟨h1, fun C hC hch => ?_⟩
      by_contra hinf
      obtain ⟨v, hv⟩ := exists_cone h1 hC hch hinf
      exact h2 v hv
  have hBad : ∀ v, IsFSigmaSet (Bad v)ᶜ := by
    intro v
    let E : (List ℕ × List ℕ) ⊕ ℕ → Set (ℕ → Bool) := Sum.elim
      (fun p => {c | p.1 ∈ cone v c ∧ p.2 ∈ cone v c ∧ ¬ (p.1 <+: p.2 ∨ p.2 <+: p.1)})
      (fun n => {c | ∀ a, v <+: a → n ≤ a.length → a ∉ nodes c})
    have hE : ∀ i, IsClosed (E i) := by
      have hc : ∀ a, IsClosed {c : ℕ → Bool | a ∈ cone v c} := fun a => by
        by_cases hv : v <+: a
        · convert (isClopen_mem a).1 using 1
          ext c
          simp [cone, hv]
        · have e : {c : ℕ → Bool | a ∈ cone v c} = ∅ := by
            ext c
            exact iff_of_false (fun h => hv h.2) id
          rw [e]
          exact isClosed_empty
      rintro (p | n)
      · by_cases hp : p.1 <+: p.2 ∨ p.2 <+: p.1
        · convert isClosed_empty (X := ℕ → Bool)
          ext c
          simp only [E, Sum.elim_inl, mem_ofPred_eq, mem_empty_iff_false, iff_false]
          exact fun h => h.2.2 hp
        · convert (hc p.1).inter (hc p.2) using 1
          ext c
          simp only [E, Sum.elim_inl, mem_ofPred_eq, mem_inter_iff]
          exact ⟨fun h => ⟨h.1, h.2.1⟩, fun h => ⟨h.1, h.2, hp⟩⟩
      · simp only [E, Sum.elim_inr, ofPred_forall]
        exact isClosed_iInter fun a => isClosed_iInter fun _ => isClosed_iInter fun _ =>
          (isClopen_mem a).compl.1
    have : (Bad v)ᶜ = ⋃ i, E i := by
      ext c
      rw [mem_compl_iff, mem_iUnion]
      constructor
      · intro h
        by_cases hch : Chn (cone v c)
        · have hni : ¬ (cone v c).Infinite := fun hi => h ⟨hch, hi⟩
          rw [chn_infinite_iff hch] at hni
          push Not at hni
          obtain ⟨n, hn⟩ := hni
          refine ⟨.inr n, fun a ha hna hac => ?_⟩
          exact absurd (hn a ⟨hac, ha⟩) (not_lt.2 hna)
        · unfold Chn at hch
          push Not at hch
          obtain ⟨a, ha, b, hb, hab⟩ := hch
          exact ⟨.inl (a, b), ha, hb, fun h => h.elim hab.1 hab.2⟩
      · rintro ⟨(p | n), hi⟩ ⟨hch, hinf⟩
        · exact hi.2.2 (hch _ hi.1 _ hi.2.1)
        · obtain ⟨a, ha, hna⟩ := (chn_infinite_iff hch).1 hinf n
          exact hi a ha.2 hna ha.1
    rw [this]
    exact isFSigma_iUnion E hE
  choose G hGc hG using hBad
  refine ⟨fun n => ⋃ p : ℕ × ℕ, H p.1 ∩ G (enc.symm n) p.2,
    fun n => isFSigma_iUnion _ fun p => (hHc _).inter (hGc _ _), ?_⟩
  ext c
  rw [mem_ofPred_eq, hchar, hH, mem_iInter]
  constructor
  · rintro ⟨⟨k, hk⟩, h2⟩ n
    have : c ∈ (Bad (enc.symm n))ᶜ := h2 _
    rw [hG, mem_iUnion] at this
    obtain ⟨m, hm⟩ := this
    exact mem_iUnion.2 ⟨(k, m), hk, hm⟩
  · intro h
    refine ⟨?_, fun v => ?_⟩
    · obtain ⟨p, hp, _⟩ := mem_iUnion.1 (h 0)
      exact ⟨p.1, hp⟩
    · obtain ⟨p, _, hp⟩ := mem_iUnion.1 (h (enc v))
      rw [enc.symm_apply_apply] at hp
      change c ∈ (Bad v)ᶜ
      rw [hG]
      exact mem_iUnion.2 ⟨_, hp⟩

/-! ### Formulas on branches -/

private theorem exists_of_residual {G U : Set (ℕ → ℕ)} (hG : G ∈ residual (ℕ → ℕ))
    (hU : IsOpen U) (hne : U.Nonempty) : (U ∩ G).Nonempty :=
  (dense_of_mem_residual hG).inter_open_nonempty U hU hne

private theorem measurableSet_ev (g : List ℕ → ℕ) (ψ : Fm) :
    MeasurableSet {x : ℕ → ℕ | Ev (g '' {t | Pref t x}) ψ} := by
  induction ψ with
  | atom n =>
    have : {x : ℕ → ℕ | Ev (g '' {t | Pref t x}) (.atom n)}
        = ⋃ (t : List ℕ) (_ : g t = n), {x | Pref t x} := by
      ext x
      simp only [Ev, mem_ofPred_eq, mem_image, mem_iUnion, exists_prop, and_comm]
    rw [this]
    exact (isOpen_iUnion fun t => isOpen_iUnion fun _ => isOpen_pref t).measurableSet
  | sup f ih =>
    simp only [Ev, ofPred_exists]
    exact .iUnion ih
  | inf f ih =>
    simp only [Ev, ofPred_forall]
    exact .iInter ih

private theorem branches (φ : Fm) (g : List ℕ → ℕ) (hg : Injective g) (ψ : Fm)
    (hψ : ReflTransGen Ch ψ φ) (s : List ℕ)
    (hs : ∀ᶠ x in residual (ℕ → ℕ), Pref s x → Ev (g '' {t | Pref t x}) ψ) :
    ∃ W : Set (List ℕ), W ⊆ {t | t <+: s ∨ s <+: t} ∧ Ctl φ W ∧
      (∀ t, Split W t → ReflTransGen Ch (lab φ t.length) ψ) ∧ NoChain W ∧
      Ev (g '' W) ψ := by
  induction ψ generalizing s with
  | atom n =>
    obtain ⟨x, hx, hxG⟩ := exists_of_residual hs (isOpen_pref s) (exists_pref s)
    obtain ⟨t, _, ht⟩ := hxG hx
    have hts : t <+: s := by
      by_contra hc
      have hne : ({x | Pref s x} ∩ {x | Pref t x}ᶜ).Nonempty := by
        by_cases hst : s <+: t
        · have hlt : s.length < t.length := by
            refine lt_of_le_of_ne hst.length_le fun e => hc ?_
            rw [hst.eq_of_length e]
          obtain ⟨y, hy⟩ := exists_pref (s ++ [t[s.length] + 1])
          rw [pref_snoc] at hy
          refine ⟨y, hy.1, fun hyt => ?_⟩
          have := (pref_iff _ _).1 hyt s.length hlt
          omega
        · obtain ⟨y, hy⟩ := exists_pref s
          refine ⟨y, hy, fun hyt => hst ?_⟩
          rcases chn_branch y s hy t hyt with h | h
          · exact h
          · exact absurd h hc
      obtain ⟨y, hy, hyG⟩ := exists_of_residual hs
        ((isOpen_pref s).inter (isClosed_pref t).isOpen_compl) hne
      obtain ⟨t', ht', e⟩ := hyG hy.1
      obtain rfl := hg (e.trans ht.symm)
      exact hy.2 ht'
    have hsub : ({t} : Set (List ℕ)).Subsingleton := subsingleton_singleton
    refine ⟨{t}, ?_, ctl_of_subsingleton φ hsub, ?_,
      (small_of_subsingleton φ hsub).2, t, rfl, ht⟩
    · rintro _ rfl
      exact Or.inl hts
    · intro u ⟨i, j, hij, ⟨a, ha, hai⟩, ⟨b, hb, hbj⟩⟩
      obtain rfl := hsub ha hb
      have := (List.prefix_of_prefix_length_le hai hbj (by simp)).eq_of_length (by simp)
      exact absurd (by simpa using this) hij
  | sup f ih =>
    have hex : ∃ i s', s <+: s' ∧
        ∀ᶠ x in residual (ℕ → ℕ), Pref s' x → Ev (g '' {t | Pref t x}) (f i) := by
      choose u hu hue using fun i =>
        (measurableSet_ev g (f i)).baireMeasurableSet.residualEq_isOpen
      have hue' : ∀ᶠ x in residual (ℕ → ℕ), ∀ i,
          (Ev (g '' {t | Pref t x}) (f i) ↔ x ∈ u i) :=
        eventually_countable_forall.2 fun i => (hue i).mem_iff
      have hmeet : ∃ i, ({x | Pref s x} ∩ u i).Nonempty := by
        obtain ⟨x, hx, h1, h2⟩ := exists_of_residual (hs.and hue') (isOpen_pref s) (exists_pref s)
        obtain ⟨i, hi⟩ := h1 hx
        exact ⟨i, x, hx, (h2 i).1 hi⟩
      obtain ⟨i, x, hxs, hxu⟩ := hmeet
      obtain ⟨n, hn⟩ := exists_pre_subset ((isOpen_pref s).inter (hu i))
        (x := x) ⟨hxs, hxu⟩
      let s' := pre x (max n s.length)
      have hss : s <+: s' := by
        have := pre_prefix x (le_max_right n s.length)
        rwa [show pre x s.length = s from hxs] at this
      refine ⟨i, s', hss, ?_⟩
      filter_upwards [hue'] with y hy hys
      exact (hy i).2 (hn _ (le_max_left _ _) y hys).2
    obtain ⟨i, s', hss, hs'⟩ := hex
    obtain ⟨W, hW, hc, hsp, hnc, hev⟩ := ih i (.head (Ch.sup f i) hψ) s' hs'
    refine ⟨W, fun t ht => ?_, hc, fun t ht => .tail (hsp t ht) (Ch.sup f i), hnc, i, hev⟩
    rcases hW ht with h | h
    · exact List.prefix_or_prefix_of_prefix h hss
    · exact Or.inr (hss.trans h)
  | inf f ih =>
    obtain ⟨n, hn, hlab⟩ := exists_lab hψ s.length
    obtain ⟨y, hy⟩ := exists_pref s
    obtain ⟨r, hsr, hrl⟩ : ∃ r, s <+: r ∧ r.length = n := by
      refine ⟨pre y n, ?_, length_pre _ _⟩
      have := pre_prefix y hn
      rwa [show pre y s.length = s from hy] at this
    have hW : ∀ i, ∃ W : Set (List ℕ), W ⊆ {t | t <+: r ++ [i] ∨ r ++ [i] <+: t} ∧ Ctl φ W ∧
        (∀ t, Split W t → ReflTransGen Ch (lab φ t.length) (f i)) ∧ NoChain W ∧
        Ev (g '' W) (f i) := by
      intro i
      refine ih i (.head (Ch.inf f i) hψ) (r ++ [i]) ?_
      filter_upwards [hs] with x hx hxr
      exact hx (pref_mono (hsr.trans (List.prefix_append _ _)) hxr) i
    choose W hWsub hWc hWsp hWnc hWev using hW
    have hbelow : ∀ i a, a ∈ W i → ∀ j, r ++ [j] <+: a → i = j := by
      intro i a ha j hja
      have key : r ++ [j] <+: r ++ [i] ∨ r ++ [i] <+: r ++ [j] := by
        rcases hWsub i ha with h | h
        · exact Or.inl (hja.trans h)
        · exact List.prefix_or_prefix_of_prefix hja h
      rcases key with h | h
      · have := h.eq_of_length (by simp)
        exact (by simpa using this : j = i).symm
      · have := h.eq_of_length (by simp)
        simpa using this
    have hdeep : ∀ t, Split (⋃ i, W i) t →
        t <+: r ∧ t = r ∨ ∃ i, r ++ [i] <+: t ∧ Split (W i) t := by
      intro t ⟨a, b, hab, ⟨p, hp, hpa⟩, ⟨q, hq, hqb⟩⟩
      obtain ⟨i, hi⟩ := mem_iUnion.1 hp
      obtain ⟨j, hj⟩ := mem_iUnion.1 hq
      have comp : ∀ (k : ℕ) (c : ℕ) (w : List ℕ), w ∈ W k → t ++ [c] <+: w →
          t <+: r ∨ r ++ [k] <+: t := by
        intro k c w hw hcw
        have htw : t <+: w := (List.prefix_append _ _).trans hcw
        rcases hWsub k hw with h | h
        · rcases List.prefix_concat_iff.1 (htw.trans h) with e | e
          · exact Or.inr (e ▸ List.prefix_rfl)
          · exact Or.inl e
        · rcases List.prefix_or_prefix_of_prefix htw h with h' | h'
          · rcases List.prefix_concat_iff.1 h' with e | e
            · exact Or.inr (e ▸ List.prefix_rfl)
            · exact Or.inl e
          · exact Or.inr h'
      rcases comp i a p hi hpa with htr | hri
      · by_cases htr' : t = r
        · exact Or.inl ⟨htr, htr'⟩
        -- A proper initial segment of `r` cannot split.
        have hlt : t.length < r.length :=
          lt_of_le_of_ne htr.length_le fun e => htr' (htr.eq_of_length e)
        have next : ∀ (k c : ℕ) (w : List ℕ), w ∈ W k → t ++ [c] <+: w → c = r[t.length] := by
          intro k c w hw hcw
          have h1 : t ++ [r[t.length]] <+: r := by
            have e : r.take t.length = t := (List.prefix_iff_eq_take.1 htr).symm
            have := List.take_prefix (t.length + 1) r
            rwa [← List.take_append_getElem hlt, e] at this
          have h2 : t ++ [c] <+: r ++ [k] := by
            rcases hWsub k hw with h | h
            · exact hcw.trans h
            · exact List.prefix_of_prefix_length_le hcw h (by simp; omega)
          have h3 := (List.prefix_of_prefix_length_le h2
            (h1.trans (List.prefix_append _ _)) (by simp)).eq_of_length (by simp)
          simpa using h3
        exact absurd ((next i a p hi hpa).trans (next j b q hj hqb).symm) hab
      · have hpt : r ++ [i] <+: p := hri.trans ((List.prefix_append _ _).trans hpa)
        have hqt : r ++ [i] <+: q := hri.trans ((List.prefix_append _ _).trans hqb)
        obtain rfl := hbelow j q hj i hqt
        exact Or.inr ⟨j, hri, a, b, hab, ⟨p, hi, hpa⟩, q, hj, hqb⟩
    have hsp : ∀ t, Split (⋃ i, W i) t → ReflTransGen Ch (lab φ t.length) (.inf f) := by
      intro t ht
      rcases hdeep t ht with ⟨_, rfl⟩ | ⟨i, _, hi⟩
      · rw [hrl, hlab]
      · exact .tail (hWsp i t hi) (Ch.inf f i)
    refine ⟨⋃ i, W i, ?_, ?_, hsp, ?_, fun i => (hWev i).mono (image_mono (subset_iUnion W i))⟩
    · refine iUnion_subset fun i t ht => ?_
      have hsri : s <+: r ++ [i] := hsr.trans (List.prefix_append _ _)
      rcases hWsub i ht with h | h
      · exact List.prefix_or_prefix_of_prefix h hsri
      · exact Or.inr (hsri.trans h)
    · intro t t' htt hne ht ht'
      rcases hdeep t' ht' with ⟨_, rfl⟩ | ⟨i, hi, hsi⟩
      · rcases hdeep t ht with ⟨_, rfl⟩ | ⟨j, hj, _⟩
        · exact absurd rfl hne
        · have h1 := hj.length_le
          have h2 := htt.length_le
          simp only [List.length_append, List.length_singleton] at h1
          omega
      · rcases hdeep t ht with ⟨_, rfl⟩ | ⟨j, hj, hsj⟩
        · rw [hrl, hlab]
          exact TransGen.tail' (hWsp i t' hsi) (Ch.inf f i)
        · have hjt : r ++ [j] <+: t' := hj.trans htt
          have := (List.prefix_of_prefix_length_le hjt hi (by simp)).eq_of_length (by simp)
          obtain rfl : j = i := by simpa using this
          exact hWc j t t' htt hne hsj hsi
    · intro C hC hch
      by_contra hinf
      have hlong := (chn_infinite_iff hch).1 hinf
      have key : ∀ a ∈ C, r.length + 1 ≤ a.length → ∃ i, r ++ [i] <+: a ∧ a ∈ W i := by
        intro a ha hal
        obtain ⟨i, hi⟩ := mem_iUnion.1 (hC ha)
        refine ⟨i, ?_, hi⟩
        rcases hWsub i hi with h | h
        · have e : a = r ++ [i] :=
            h.eq_of_length (le_antisymm h.length_le (by simpa using hal))
          rw [e]
        · exact h
      obtain ⟨c, hc, hcl⟩ := hlong (r.length + 1)
      obtain ⟨i, hic, _⟩ := key c hc hcl
      have hfin : (C ∩ W i).Finite := hWnc i _ inter_subset_right
        fun a ha b hb => hch a ha.1 b hb.1
      have hch' : Chn (C ∩ W i) := fun a ha b hb => hch a ha.1 b hb.1
      refine (chn_infinite_iff hch').2 (fun m => ?_) hfin
      obtain ⟨a, ha, hal⟩ := hlong (max m (r.length + 1))
      obtain ⟨j, hja, haj⟩ := key a ha ((le_max_right _ _).trans hal)
      have hji : j = i := by
        have h : r ++ [j] <+: r ++ [i] ∨ r ++ [i] <+: r ++ [j] := by
          rcases hch a ha c hc with h | h
          · exact List.prefix_or_prefix_of_prefix (hja.trans h) hic
          · exact List.prefix_or_prefix_of_prefix hja (hic.trans h)
        rcases h with h | h
        · simpa using h.eq_of_length (by simp)
        · have := h.eq_of_length (by simp)
          exact (by simpa using this : i = j).symm
      exact ⟨a, ⟨ha, hji ▸ haj⟩, (le_max_left _ _).trans hal⟩

/-! ### The conclusion -/

theorem disproved : ¬ HrusakMezaUniversalFSigmaDeltaIdeal := by
  rintro ⟨I, hI, hF, huniv⟩
  have hm : MeasurableSet (idealAsCantorSet I) := by
    obtain ⟨F, hF, e⟩ := hF
    rw [e]
    refine .iInter fun n => ?_
    obtain ⟨G, hG, e'⟩ := hF n
    rw [e']
    exact .iUnion fun m => (hG m).measurableSet
  have hsep : ∃ φ : Fm, ∀ B : Set ℕ, (B ∉ I → Ev B φ) ∧ (B ∈ I → ¬ Ev B φ) := by
    classical
    let ch : Set ℕ → ℕ → Bool := fun B n => decide (n ∈ B)
    have code : ∀ B : Set ℕ, st (ch B) = B := fun B => by
      ext n
      simp [st, ch]
    have mem : ∀ c : ℕ → Bool, c ∈ idealAsCantorSet I ↔ st c ∈ I := fun _ => Iff.rfl
    have : PolishSpace Bool := ⟨⟩
    have surj : ∀ S : Set (ℕ → Bool), MeasurableSet S → S.Nonempty →
        ∃ f : (ℕ → ℕ) → (ℕ → Bool), Continuous f ∧ range f = S := by
      intro S hS hne
      obtain ⟨β, _, _, f, hf, hr⟩ :=
        MeasureTheory.analyticSet_iff_exists_polishSpace_range.1 hS.analyticSet
      have : Nonempty β := by
        rw [← hr] at hne
        exact ⟨hne.some_mem.choose⟩
      obtain ⟨g, hg, hgs⟩ := PolishSpace.exists_nat_nat_continuous_surjective β
      exact ⟨f ∘ g, hf.comp hg, by rw [hgs.range_comp, hr]⟩
    have n1 : (idealAsCantorSet I)ᶜ.Nonempty :=
      ⟨ch univ, fun h => hI.2.2.2.2 (by rwa [mem, code] at h)⟩
    have n2 : (idealAsCantorSet I).Nonempty :=
      ⟨ch ∅, by rw [mem, code]; exact hI.1⟩
    obtain ⟨f, hf, ef⟩ := surj _ hm.compl n1
    obtain ⟨g, hg, eg⟩ := surj _ hm n2
    obtain ⟨φ, hp, hn⟩ := separation f g hf hg fun x y => by
      by_contra hc
      push Not at hc
      have hx : f x ∈ (idealAsCantorSet I)ᶜ := ef ▸ mem_range_self x
      have hy : g y ∈ idealAsCantorSet I := eg ▸ mem_range_self y
      refine hx ((mem _).2 (hI.2.1 _ ((mem _).1 hy) _ fun m hm => ?_))
      exact Bool.eq_true_of_not_eq_false (hc m hm)
    refine ⟨φ, fun B => ⟨fun hB => ?_, fun hB => ?_⟩⟩
    · have : ch B ∈ range f := by
        rw [ef, mem_compl_iff, mem, code]
        exact hB
      obtain ⟨x, hx⟩ := this
      have := hp x
      rwa [hx, code] at this
    · have : ch B ∈ range g := by
        rw [eg, mem, code]
        exact hB
      obtain ⟨y, hy⟩ := this
      have := hn y
      rwa [hy, code] at this
  obtain ⟨φ, hφ⟩ := hsep
  let J : Set (Set ℕ) := {A | Small φ (enc ⁻¹' A)}
  have hJ : IsIdealOnNat J := by
    refine ⟨?_, fun A hA B hBA => ?_, fun A hA B hB => ?_, fun n => ?_, fun h => ?_⟩
    · exact small_of_subsingleton φ (by simp)
    · exact small_mono (preimage_mono hBA) hA
    · exact small_union hA hB
    · exact small_of_subsingleton φ (subsingleton_singleton.preimage enc.injective)
    · obtain ⟨_, h2⟩ := h
      exact branch_infinite (fun _ => 0)
        (h2 _ (by simp) (chn_branch _))
  have hJF : IsFSigmaDeltaSet (idealAsCantorSet J) := by
    have : idealAsCantorSet J = {c | Small φ (nodes c)} := rfl
    rw [this]
    exact isFSigmaDelta_small φ
  obtain ⟨X, _, e, he⟩ := huniv J hJ hJF
  let k : List ℕ → ℕ := fun t => (e (enc t)).val
  have hk : Injective k := fun a b h => enc.injective (e.injective (Subtype.val_injective h))
  have htrace : ∀ W : Set (List ℕ), Small φ W ↔ k '' W ∈ I := by
    intro W
    have h1 : enc ⁻¹' (enc '' W) = W := preimage_image_eq _ enc.injective
    have h2 : Subtype.val '' (e '' (enc '' W)) = k '' W := by
      rw [image_image, image_image]
    have h3 := he (enc '' W)
    change Small φ (enc ⁻¹' (enc '' W)) ↔ Subtype.val '' (e '' (enc '' W)) ∈ I at h3
    rwa [h1, h2] at h3
  obtain ⟨W, _, hc, _, hnc, hev⟩ := branches φ k hk φ .refl [] <|
    Eventually.of_forall fun x _ => by
      refine (hφ _).1 fun h => ?_
      exact branch_infinite x (((htrace _).2 h).2 _ Subset.rfl (chn_branch x))
  exact (hφ _).2 ((htrace W).1 ⟨inH_of_ctl hc, hnc⟩) hev

end TopologyByExample.OpenProblems.Resolved.TbeOp2136
