/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Spaces.FranklinRajagopalan

/-!
# TBE-OP-1349: a scattered compactum with no separately continuous mean

We disprove `Opit2Ch57To70.LvivScatteredCompactSeparatelyContinuousMean`: not every scattered
compact Hausdorff space `X` carries a commutative idempotent operation `m : X × X → X` that is
continuous in each variable. This is a result of Banakh, Bonnet and Kubiś (*Means on scattered
compacta*, Topol. Algebra Appl. 2 (2014), Lemma 1 and Corollary 1), answering a question of
Banakh, Gutik and Rajagopalan.

## The space

The counterexample is the one-point compactification `X` of the Franklin–Rajagopalan space
`FR` (`TopologyByExample.FranklinRajagopalan`). It is compact, Hausdorff and scattered; the
natural numbers are dense in it; and the indices form a copy of a well order in which every
countable set is bounded, every strictly increasing sequence converges to an index, and each
successor index has a neighbourhood containing no other index.

## Proof

Call a set of indices *unbounded* if it has elements above every index, and *closed* if it
contains the limit of each strictly increasing sequence of its elements. Countably many closed
unbounded sets have an unbounded intersection (`unbounded_iInter`).

Let `m` be a separately continuous commutative idempotent operation on `X`. For a natural
number `a` and a point `b`, the sets `F a b = {α | m (a, α) = b}` and `E a = {α | m (a, α) = α}`
of indices are closed. Let `B` be the set of `a` with `E a` unbounded, and `K` the set of indices
in the closure of `B`.

* `K` is unbounded. Otherwise choose `α₀` above `K` and above every bounded `F a b` (with `b`
  a natural number or `∞`) and every bounded `E a`, and let `C` be the intersection of the
  unbounded ones. Two points of `C` above `α₀` give `c ∈ C` and an index `δ > α₀` with
  `m (c, δ) ≠ δ`, and by continuity a successor index `α > α₀` with `m (c, α) ≠ α`. Separating
  `m (c, α)` from `α` and using `m (α, α) = α`, one finds a neighbourhood `V` of `α` with
  `m (α, a) = α` for every natural number `a ∈ V` (a value outside the indices would lie in an
  unbounded `F a b`, hence equal `m (c, a)`). Choosing such an `a` outside the closure of `B`
  puts `α > α₀` in `E a`, so `E a` is unbounded and `a ∈ B`: a contradiction.
* So `K` and the `E a` with `a ∈ B` have unbounded intersection; for two distinct indices `c, d`
  in it, `m (c, ·)` is `c` on `B`, hence on its closure, so `m (c, d) = c` and likewise
  `m (d, c) = d`, contradicting commutativity.

The argument follows the proof of Lemma 1 of Banakh–Bonnet–Kubiś, specialised to this space and
rearranged so that only one successor index is needed.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Order

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1349

open TopologyByExample TopologyByExample.FranklinRajagopalan

/-- An index of the Franklin–Rajagopalan space, as a point of its one-point compactification. -/
def pt (i : Index) : OnePoint FranklinRajagopalan := (index i : FranklinRajagopalan)

/-- A natural number, as a point of the one-point compactification. -/
def nd (n : ℕ) : OnePoint FranklinRajagopalan := (nat n : FranklinRajagopalan)

/-- The points of the one-point compactification that are not indices. -/
def outer : Option ℕ → OnePoint FranklinRajagopalan
  | none => OnePoint.infty
  | some n => nd n

/-- Distinct indices give distinct points. -/
theorem pt_injective : Function.Injective pt := fun _ _ h ↦
  index_injective (OnePoint.coe_injective h)

/-- A point that is not an index is a natural number or the point at infinity. -/
theorem exists_outer {x : OnePoint FranklinRajagopalan} (hx : x ∉ range pt) :
    ∃ o, x = outer o := by
  induction x using OnePoint.rec with
  | infty => exact ⟨none, rfl⟩
  | coe y =>
    cases y with
    | nat n => exact ⟨some n, rfl⟩
    | index i => exact absurd ⟨i, rfl⟩ hx

/-- The natural numbers are dense in the one-point compactification. -/
theorem denseRange_nd : DenseRange nd := by
  have : NoncompactSpace FranklinRajagopalan := not_compactSpace_iff.1 not_compactSpace
  exact OnePoint.denseRange_coe.comp dense_range_nat OnePoint.continuous_coe

/-- A set of indices is unbounded if it has elements above every index. -/
def Unbounded (S : Set Index) : Prop := ∀ γ, ∃ α ∈ S, γ < α

/-- A set of indices is closed under limits of strictly increasing sequences. -/
def SeqClosed (S : Set Index) : Prop :=
  ∀ c : ℕ → Index, StrictMono c → (∀ n, c n ∈ S) → ∀ s,
    Tendsto (fun n ↦ index (c n)) atTop (𝓝 (index s)) → s ∈ S

/-- The limit of a strictly increasing sequence of indices lies above its terms. -/
theorem le_of_tendsto {c : ℕ → Index} (hc : StrictMono c) {s : Index}
    (h : Tendsto (fun n ↦ index (c n)) atTop (𝓝 (index s))) (n : ℕ) : c n ≤ s := by
  by_contra hlt
  rw [not_le] at hlt
  obtain ⟨j, hjs, hj⟩ :=
    ((h.eventually_mem (downSet_mem_nhds s)).and (eventually_ge_atTop n)).exists
  exact (hlt.trans_le (hc.monotone hj)).not_ge (index_mem_downSet.1 hjs)

/-- The indices lying in a closed set form a closed set of indices. -/
theorem seqClosed_preimage {A : Set (OnePoint FranklinRajagopalan)} (hA : IsClosed A) :
    SeqClosed {α | pt α ∈ A} := fun _ _ hcS _ h ↦
  hA.mem_of_tendsto ((OnePoint.continuous_coe.tendsto _).comp h) (Eventually.of_forall hcS)

/-- The set of all indices is closed. -/
theorem seqClosed_univ : SeqClosed univ := fun _ _ _ _ _ ↦ trivial

/-- **Countably many closed unbounded sets of indices have unbounded intersection.** -/
theorem unbounded_iInter {I : Type*} [Countable I] (S : I → Set Index)
    (hc : ∀ i, SeqClosed (S i)) (hu : ∀ i, Unbounded (S i)) : Unbounded (⋂ i, S i) := by
  intro γ
  cases isEmpty_or_nonempty I with
  | inl _ =>
    obtain ⟨α, hα⟩ := exists_gt γ
    exact ⟨α, by simp, hα⟩
  | inr _ =>
    obtain ⟨f, hf⟩ := exists_surjective_nat I
    have hT : ∀ (k : ℕ) (α : Index), ∃ j ∈ S (f k.unpair.1) ∩ Ioi γ, α < j := by
      intro k α
      obtain ⟨j, hj, hlt⟩ := hu (f k.unpair.1) (max α γ)
      exact ⟨j, ⟨hj, (le_max_right _ _).trans_lt hlt⟩, (le_max_left _ _).trans_lt hlt⟩
    obtain ⟨c, hc', hcS⟩ := exists_strictMono_forall_mem hT
    obtain ⟨s, -, hs⟩ := exists_tendsto_of_strictMono hc'
    refine ⟨s, mem_iInter.2 fun i ↦ ?_, (hcS 0).2.trans_le (le_of_tendsto hc' hs 0)⟩
    obtain ⟨n, rfl⟩ := hf i
    have hmono : StrictMono fun j ↦ Nat.pair n j := fun _ _ h ↦ Nat.pair_lt_pair_right n h
    refine hc (f n) (fun j ↦ c (Nat.pair n j)) (hc'.comp hmono) (fun j ↦ ?_) s
      (hs.comp hmono.tendsto_atTop)
    have := (hcS (Nat.pair n j)).1
    rwa [Nat.unpair_pair] at this

variable (m : OnePoint FranklinRajagopalan × OnePoint FranklinRajagopalan →
  OnePoint FranklinRajagopalan)

/-- The indices `α` with `m (a, α) = b`. -/
def fib (a : ℕ) (b : OnePoint FranklinRajagopalan) : Set Index := {α | m (nd a, pt α) = b}

/-- The indices `α` with `m (a, α) = α`. -/
def fix (a : ℕ) : Set Index := {α | m (nd a, pt α) = pt α}

/-- The natural numbers `a` for which `fix m a` is unbounded. -/
def goodSet : Set ℕ := {a | Unbounded (fix m a)}

/-- The indices in the closure of `goodSet m`. -/
def limSet : Set Index := {α | pt α ∈ closure (nd '' goodSet m)}

variable {m}
variable (hm : ∀ x, Continuous fun y ↦ m (x, y)) (hcomm : ∀ x y, m (x, y) = m (y, x))
include hm

/-- The fibres `fib m a b` are closed. -/
theorem seqClosed_fib (a : ℕ) (b : OnePoint FranklinRajagopalan) : SeqClosed (fib m a b) :=
  seqClosed_preimage (A := {x | m (nd a, x) = b}) (isClosed_eq (hm _) continuous_const)

/-- The sets `fix m a` are closed. -/
theorem seqClosed_fix (a : ℕ) : SeqClosed (fix m a) :=
  seqClosed_preimage (A := {x | m (nd a, x) = x}) (isClosed_eq (hm _) continuous_id)

omit hm in
/-- The set `limSet m` is closed. -/
theorem seqClosed_limSet : SeqClosed (limSet m) :=
  seqClosed_preimage isClosed_closure

include hcomm

/-- At a successor index `α = succ k` with `m (c, α) ≠ α`, where `c` lies in every
`fib m a b` (`b` outside the indices) that has an element above `k`, `m (α, a) = α` for all
natural numbers `a` near `α`. -/
theorem exists_nhds_fix (hid : ∀ x, m (x, x) = x) {c k : Index}
    (hc : ∀ a o, ∀ α ∈ fib m a (outer o), k < α → c ∈ fib m a (outer o))
    (hne : m (pt c, pt (succ k)) ≠ pt (succ k)) :
    ∃ V : Set (OnePoint FranklinRajagopalan), IsOpen V ∧ pt (succ k) ∈ V ∧
      ∀ a, nd a ∈ V → m (pt (succ k), nd a) = pt (succ k) := by
  set α := succ k
  obtain ⟨O, U₀, hO, hU₀, hcO, hαU, hdisj⟩ := t2_separation hne
  set U' := U₀ ∩ ((↑) '' basic k α ∅ : Set (OnePoint FranklinRajagopalan)) ∩
    (fun x ↦ m (pt c, x)) ⁻¹' O
  have hU'o : IsOpen U' :=
    (hU₀.inter (OnePoint.isOpenMap_coe _ (isOpen_basic _ _ _))).inter (hO.preimage (hm _))
  have hαU' : pt α ∈ U' :=
    ⟨⟨hαU, index α, index_mem_basic_self (WithBot.coe_lt_coe.2 (lt_succ k)) _, rfl⟩, hcO⟩
  have hU'Y : ∀ j, pt j ∈ U' → j = α := by
    rintro j ⟨⟨-, y, hy, hyj⟩, -⟩
    have hyj' : y = index j := OnePoint.coe_injective hyj
    rw [hyj'] at hy
    exact eq_succ_of_index_mem_basic hy
  refine ⟨U' ∩ (fun x ↦ m (pt α, x)) ⁻¹' U', hU'o.inter (hU'o.preimage (hm _)),
    ⟨hαU', by simpa [hid] using hαU'⟩, fun a ha ↦ ?_⟩
  have hb : m (pt α, nd a) ∈ U' := ha.2
  by_cases hY : m (pt α, nd a) ∈ range pt
  · obtain ⟨j, hj⟩ := hY
    rw [← hj, hU'Y j (hj ▸ hb)]
  obtain ⟨o, ho⟩ := exists_outer hY
  have hαF : α ∈ fib m a (outer o) := by
    change m (nd a, pt α) = outer o
    rw [hcomm, ho]
  have hcF : m (pt c, nd a) = m (pt α, nd a) := by
    have := hc a o α hαF (lt_succ k)
    change m (nd a, pt c) = outer o at this
    rw [hcomm, this, ho]
  exact absurd (hcF ▸ ha.1.2 : m (pt α, nd a) ∈ O)
    (Set.disjoint_left.1 hdisj |>.mt (not_not.2 hb.1.1))

/-- **The set `limSet m` is unbounded.** -/
theorem unbounded_limSet (hid : ∀ x, m (x, x) = x) : Unbounded (limSet m) := by
  by_contra hK
  simp only [Unbounded, not_forall, not_exists, not_and, not_lt] at hK
  obtain ⟨β, hβ⟩ := hK
  let T : (ℕ × Option ℕ) ⊕ ℕ → Set Index
    | .inl p => fib m p.1 (outer p.2)
    | .inr b => fix m b
  have hTc : ∀ i, SeqClosed (T i) := by
    rintro (p | b)
    · exact seqClosed_fib hm _ _
    · exact seqClosed_fix hm _
  have hbd : ∀ i, ∃ β' : Index, ¬Unbounded (T i) → ∀ α ∈ T i, α ≤ β' := by
    intro i
    by_cases h : Unbounded (T i)
    · exact ⟨β, fun h' ↦ absurd h h'⟩
    · simp only [Unbounded, not_forall, not_exists, not_and, not_lt] at h
      obtain ⟨β', hβ'⟩ := h
      exact ⟨β', fun _ ↦ hβ'⟩
  choose bnd hbnd using hbd
  obtain ⟨α₀, hα₀⟩ := exists_forall_lt_of_countable_towerLength
    ((countable_range bnd).insert β)
  have hβα₀ : β < α₀ := hα₀ β (mem_insert _ _)
  have hbig : ∀ i, ∀ α ∈ T i, α₀ < α → Unbounded (T i) := by
    intro i α hα hlt
    by_contra h
    exact hlt.not_ge ((hbnd i h α hα).trans (hα₀ _ (mem_insert_of_mem _ ⟨i, rfl⟩)).le)
  classical
  let S : (ℕ × Option ℕ) ⊕ ℕ → Set Index := fun i ↦ if Unbounded (T i) then T i else univ
  have hSc : ∀ i, SeqClosed (S i) := fun i ↦ by
    simp only [S]; split_ifs
    · exact hTc i
    · exact seqClosed_univ
  have hSu : ∀ i, Unbounded (S i) := fun i ↦ by
    simp only [S]; split_ifs with h
    · exact h
    · exact fun γ ↦ (exists_gt γ).imp fun α h ↦ ⟨trivial, h⟩
  have hCu := unbounded_iInter S hSc hSu
  have hmemT : ∀ x ∈ ⋂ i, S i, ∀ i, Unbounded (T i) → x ∈ T i := fun x hx i h ↦ by
    have := mem_iInter.1 hx i
    simpa [S, h] using this
  obtain ⟨c₁, hc₁, hc₁0⟩ := hCu α₀
  obtain ⟨c₂, hc₂, hc₁₂⟩ := hCu c₁
  -- An element `c` of the intersection and an index `δ > α₀` with `m (c, δ) ≠ δ`.
  obtain ⟨c, hc, δ, hδ0, hcδ⟩ : ∃ c ∈ ⋂ i, S i, ∃ δ, α₀ < δ ∧ m (pt c, pt δ) ≠ pt δ := by
    by_cases h : m (pt c₁, pt c₂) = pt c₂
    · refine ⟨c₂, hc₂, c₁, hc₁0, fun h' ↦ hc₁₂.ne (pt_injective ?_)⟩
      rw [← h', hcomm, h]
    · exact ⟨c₁, hc₁, c₂, hc₁0.trans hc₁₂, h⟩
  -- A successor index `α = succ k > α₀` with `m (c, α) ≠ α`.
  have hU : {x | m (pt c, x) ≠ x} ∈ 𝓝 (pt δ) := (isOpen_ne_fun (hm _) continuous_id).mem_nhds hcδ
  obtain ⟨⟨g, F⟩, hg, hgsub⟩ := (hasBasis_nhds_index δ).mem_iff.1
    (OnePoint.continuous_coe.continuousAt.preimage_mem_nhds hU)
  obtain ⟨k, hgk, hk0, hkδ⟩ : ∃ k : Index, g ≤ k ∧ α₀ ≤ k ∧ k < δ := by
    induction g using WithBot.recBotCoe with
    | bot => exact ⟨α₀, bot_le, le_rfl, hδ0⟩
    | coe γ =>
      exact ⟨max γ α₀, WithBot.coe_le_coe.2 (le_max_left _ _), le_max_right _ _,
        max_lt (WithBot.coe_lt_coe.1 hg) hδ0⟩
  have hne : m (pt c, pt (succ k)) ≠ pt (succ k) :=
    hgsub (index_mem_basic.2 ⟨hgk.trans_lt (WithBot.coe_lt_coe.2 (lt_succ k)),
      succ_le_of_lt hkδ⟩)
  have hk : ∀ a o, ∀ α ∈ fib m a (outer o), k < α → c ∈ fib m a (outer o) :=
    fun a o α hα hkα ↦ hmemT c hc (.inl (a, o))
      (hbig (.inl (a, o)) α hα (hk0.trans_lt hkα))
  obtain ⟨V, hVo, hαV, hV⟩ := exists_nhds_fix hm hcomm hid hk hne
  have hα0 : α₀ < succ k := hk0.trans_lt (lt_succ k)
  have hαK : pt (succ k) ∉ closure (nd '' goodSet m) := fun h ↦
    (hβα₀.trans hα0).not_ge (hβ _ h)
  obtain ⟨a, haV, haK⟩ := denseRange_nd.exists_mem_open (hVo.inter isClosed_closure.isOpen_compl)
    ⟨_, hαV, hαK⟩
  have haE : succ k ∈ fix m a := by
    change m (nd a, pt (succ k)) = pt (succ k)
    rw [hcomm, hV a haV]
  exact haK (subset_closure ⟨a, hbig (.inr a) _ haE hα0, rfl⟩)

/-- **No separately continuous mean** on the one-point compactification of the
Franklin–Rajagopalan space. -/
theorem no_mean (hid : ∀ x, m (x, x) = x) : False := by
  classical
  let S : Option ℕ → Set Index
    | none => limSet m
    | some b => if b ∈ goodSet m then fix m b else univ
  have hSc : ∀ i, SeqClosed (S i) := by
    rintro (_ | b)
    · exact seqClosed_limSet
    · simp only [S]; split_ifs
      · exact seqClosed_fix hm b
      · exact seqClosed_univ
  have hSu : ∀ i, Unbounded (S i) := by
    rintro (_ | b)
    · exact unbounded_limSet hm hcomm hid
    · simp only [S]; split_ifs with h
      · exact h
      · exact fun γ ↦ (exists_gt γ).imp fun α h ↦ ⟨trivial, h⟩
  have hCu := unbounded_iInter S hSc hSu
  have hkey : ∀ x ∈ ⋂ i, S i, ∀ y ∈ closure (nd '' goodSet m), m (pt x, y) = pt x := by
    intro x hx
    refine fun y hy ↦ closure_minimal ?_ (isClosed_eq (hm _) continuous_const) hy
    rintro _ ⟨b, hb, rfl⟩
    have : x ∈ S (some b) := mem_iInter.1 hx (some b)
    simp only [S, hb, ↓reduceIte] at this
    change m (nd b, pt x) = pt x at this
    rwa [hcomm] at this
  have hK : ∀ x ∈ ⋂ i, S i, pt x ∈ closure (nd '' goodSet m) := fun x hx ↦
    mem_iInter.1 hx none
  obtain ⟨c, hc, -⟩ := hCu (Classical.arbitrary Index)
  obtain ⟨d, hd, hcd⟩ := hCu c
  refine hcd.ne (pt_injective ?_)
  rw [← hkey c hc _ (hK d hd), hcomm, hkey d hd _ (hK c hc)]

omit hm hcomm in
/-- **Not every scattered compact Hausdorff space has a separately continuous mean**: the
one-point compactification of the Franklin–Rajagopalan space has none. -/
theorem disproved : ¬Opit2Ch57To70.LvivScatteredCompactSeparatelyContinuousMean := by
  intro h
  have : T2Space (OnePoint FranklinRajagopalan) := t2Space_onePoint
  have : ScatteredSpace (OnePoint FranklinRajagopalan) :=
    scatteredSpace_onePoint_iff.2 inferInstance
  obtain ⟨m, hm, hid, hcomm⟩ := h (OnePoint FranklinRajagopalan) inferInstance inferInstance
    inferInstance
  exact no_mean hm hcomm hid

end TopologyByExample.OpenProblems.Solutions.TbeOp1349
