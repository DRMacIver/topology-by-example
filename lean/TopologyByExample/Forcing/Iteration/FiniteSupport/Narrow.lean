/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Often
public import TopologyByExample.Forcing.Iteration.FiniteSupport.CountableTraces
public import TopologyByExample.Forcing.Iteration.FiniteSupport.Kept
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Narrow sequences in finite support iterations

A sequence `A` of sets of natural numbers of length `ω₁` is narrow if each infinite set of the model
meets all late members in infinite sets. The complements of the members of a tower form such a
sequence, and an eventually splitting sequence consists of two narrow sequences. This is an instance
of `EventuallyHits`: the large sets are the infinite sets, and the final segments of the member at
`η` have to be hit from some point on.

An order is robust for `A` if for each name of an infinite set and each late member of the sequence
no condition forces that the two sets have bounded intersection.

* `Tower.Segments.hitsBelow` and `Tower.Segments.robust`: robustness is the condition `HitsBelow`
  for this instance.
* `Tower.Narrow.robust_of_traces`: ccc posets with countable traces are robust.
* `Tower.Narrow.robust_of_test`: an order is robust if countably many sets test it.
* `FSFrame.narrow`: a finite support iteration with robust iterands keeps a narrow sequence.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Hechler

namespace Tower

/-- The section of `A` at `η` has infinite intersection with the set defined by `P`. -/
@[expose] def Hits (A η : ZFSet.{u}) (P : ZFSet.{u} → Prop) : Prop :=
  Often fun j ↦ ZFSet.pair η j ∈ A ∧ P j

/-- Every infinite set of natural numbers in `N` has infinite intersection with the sections of `A`
from some point on. -/
@[expose] def Narrow (N : Set ZFSet.{u}) (A O : ZFSet.{u}) : Prop :=
  ∀ x ∈ N, Often (· ∈ x) → ∃ ξ ∈ O, ∀ η ∈ O, ξ ∈ η → Hits A η (· ∈ x)

/-- Let `Neg` and `Pos` relate numbers to the conditions that exclude them and that include them.
If the conditions below `ξ₀` allow arbitrarily large members, then for late `η` no such condition
excludes all large members of the section of `A` at `η`. -/
@[expose] def Robust (N : Set ZFSet.{u}) (A O R : ZFSet.{u}) : Prop :=
  ∀ Neg ∈ N, ∀ Pos : ZFSet.{u},
    (∀ j ξ η, ZFSet.pair j ξ ∈ Neg → ZFSet.pair η ξ ∈ R → ZFSet.pair j η ∈ Neg) →
    (∀ j ξ η, ZFSet.pair j ξ ∈ Pos → ZFSet.pair η ξ ∈ R → ZFSet.pair j η ∈ Pos) →
    (∀ j ξ, ZFSet.pair j ξ ∈ Neg → ZFSet.pair j ξ ∉ Pos) →
    ∀ ξ₀, (∀ ξ, ZFSet.pair ξ ξ₀ ∈ R → ∀ m ∈ ZFSet.omega.{u},
      ∃ η, ZFSet.pair η ξ ∈ R ∧ ∃ j ∈ ZFSet.omega.{u}, m ∈ j ∧ ZFSet.pair j η ∈ Pos) →
    ∃ ξ ∈ O, ∀ η ∈ O, ξ ∈ η → ∀ ζ, ZFSet.pair ζ ξ₀ ∈ R → ∀ m ∈ ZFSet.omega.{u},
      ∃ j ∈ ZFSet.omega.{u}, m ∈ j ∧ ZFSet.pair η j ∈ A ∧ ZFSet.pair j ζ ∉ Neg

/-- The members of `E` are the final segments of the natural numbers, and `T` relates each `η ∈ O`
to the final segments of the section of `A` at `η`. -/
structure Segments (A O E T : ZFSet.{u}) : Prop where
  often : ∀ P : ZFSet.{u} → Prop, (∀ e ∈ E, ∃ i ∈ e, P i) ↔ Often P
  hits : ∀ P : ZFSet.{u} → Prop, ∀ η ∈ O,
    (∀ a, ZFSet.pair η a ∈ T → ∃ i ∈ a, P i) ↔ Hits A η P

section Model

variable {N : Set ZFSet.{u}} [TransitiveModel N] {A O E T W R : ZFSet.{u}}

theorem exists_segments (hA : A ∈ N) (hO : O ∈ N) : ∃ E ∈ N, ∃ T ∈ N, Segments A O E T := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hp := powersetIn_mem hw
  refine ⟨ZFSet.sep (fun e ↦ ∃ m ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u}, j ∈ e ↔ m ∈ j)
      (powersetIn N ZFSet.omega), sep_mem_of_definable (by zfdef) hp,
    ZFSet.pairSep (fun η a ↦ ∃ m ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u},
      j ∈ a ↔ m ∈ j ∧ ZFSet.pair η j ∈ A) O (powersetIn N ZFSet.omega),
    pairSep_mem (by zfdef) hO hp, fun P ↦ ⟨fun h m hm ↦ ?_, fun h e he ↦ ?_⟩,
    fun P η hη ↦ ⟨fun h m hm ↦ ?_, fun h a ha ↦ ?_⟩⟩
  · have hmN := trans hw hm
    obtain ⟨j, hj, hP⟩ := h (ZFSet.sep (m ∈ ·) ZFSet.omega) (ZFSet.mem_sep.mpr
      ⟨(mem_powersetIn hw).mpr ⟨sep_mem_of_definable (by zfdef) hw, ZFSet.sep_subset⟩, m, hm,
        fun j hj ↦ ZFSet.mem_sep.trans (and_iff_right hj)⟩)
    exact ⟨j, (ZFSet.mem_sep.mp hj).1, (ZFSet.mem_sep.mp hj).2, hP⟩
  · obtain ⟨-, m, hm, he⟩ := ZFSet.mem_sep.mp he
    obtain ⟨j, hj, hmj, hP⟩ := h m hm
    exact ⟨j, (he j hj).mpr hmj, hP⟩
  · have hmN := trans hw hm
    have hηN := trans hO hη
    obtain ⟨j, hj, hP⟩ := h (ZFSet.sep (fun j ↦ m ∈ j ∧ ZFSet.pair η j ∈ A) ZFSet.omega)
      (pair_mem_pairSep.mpr ⟨hη, (mem_powersetIn hw).mpr
        ⟨sep_mem_of_definable (by zfdef) hw, ZFSet.sep_subset⟩, m, hm,
          fun j hj ↦ ZFSet.mem_sep.trans (and_iff_right hj)⟩)
    obtain ⟨hj, hmj, hjA⟩ := ZFSet.mem_sep.mp hj
    exact ⟨j, hj, hmj, hjA, hP⟩
  · obtain ⟨-, -, m, hm, ha⟩ := pair_mem_pairSep.mp ha
    obtain ⟨j, hj, hmj, hjA, hP⟩ := h m hm
    exact ⟨j, (ha j hj).mpr ⟨hmj, hjA⟩, hP⟩

/-- A sequence is narrow if and only if the infinite sets hit the final segments of its members. -/
theorem Segments.narrow_iff (h : Segments A O E T) :
    Narrow N A O ↔ EventuallyHits N ZFSet.omega E T O := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  constructor
  · intro hA D hD _ hl
    obtain ⟨ξ, hξ, hs⟩ := hA D hD ((h.often _).mp hl)
    exact ⟨ξ, hξ, fun η hη hlt ↦ (h.hits _ η hη).mpr (hs η hη hlt)⟩
  · intro hT x hx ho
    obtain ⟨ξ, hξ, hs⟩ := hT (x ∩ ZFSet.omega) (inter_mem hx hw)
      (fun _ h ↦ (ZFSet.mem_inter.mp h).2)
      ((h.often _).mpr (ho.mono fun j hj hjx ↦ ZFSet.mem_inter.mpr ⟨hjx, hj⟩))
    exact ⟨ξ, hξ, fun η hη hlt ↦ ((h.hits _ η hη).mp (hs η hη hlt)).mono fun j _ hj ↦
      ⟨hj.1, (ZFSet.mem_inter.mp hj.2).1⟩⟩

/-- A robust order satisfies the condition `HitsBelow` for the final segments. -/
theorem Segments.hitsBelow (h : Segments A O E T) (hW : W ∈ N) (hR : R ∈ N)
    (hRW : R ⊆ ZFSet.prod W W) (hrefl : ∀ ζ ∈ W, ZFSet.pair ζ ζ ∈ R)
    (htr : ∀ ζ ζ' ζ'', ZFSet.pair ζ ζ' ∈ R → ZFSet.pair ζ' ζ'' ∈ R → ZFSet.pair ζ ζ'' ∈ R)
    (hzero : ∀ ζ ∈ W, ZFSet.pair ζ ∅ ∈ R) (hr : Robust N A O R) :
    HitsBelow N W R ZFSet.omega E T O := by
  intro Y hY hYs hYd hYl
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hl {ζ ζ' : ZFSet.{u}} (h : ZFSet.pair ζ ζ' ∈ R) := (ZFSet.pair_mem_prod.mp (hRW h)).1
  obtain ⟨ξ, hξ, hs⟩ := hr
    (ZFSet.pairSep (fun j ζ ↦ ∀ ζ' ∈ W, ZFSet.pair ζ' ζ ∈ R → ZFSet.pair ζ' j ∉ Y) ZFSet.omega W)
    (pairSep_mem (by zfdef) hw hW) (ZFSet.pairSep (fun j ζ ↦ ZFSet.pair ζ j ∈ Y) ZFSet.omega W)
    (fun j ζ ζ' hj hle ↦ by
      obtain ⟨hj, -, hn⟩ := pair_mem_pairSep.mp hj
      exact pair_mem_pairSep.mpr ⟨hj, hl hle, fun θ hθ h1 ↦ hn θ hθ (htr _ _ _ h1 hle)⟩)
    (fun j ζ ζ' hj hle ↦ by
      obtain ⟨hj, -, hn⟩ := pair_mem_pairSep.mp hj
      exact pair_mem_pairSep.mpr ⟨hj, hl hle, hYd _ _ _ hle hn⟩)
    (fun j ζ hn hp ↦ by
      obtain ⟨-, hζ, hn⟩ := pair_mem_pairSep.mp hn
      exact hn ζ hζ (hrefl ζ hζ) (pair_mem_pairSep.mp hp).2.2) ∅ fun ζ hζ ↦ by
      have ho := (h.often fun j ↦ ∃ ζ', ZFSet.pair ζ' ζ ∈ R ∧ ZFSet.pair ζ' j ∈ Y).mp fun e he ↦ by
        obtain ⟨ζ', h1, i, hi, h2⟩ := hYl ζ (hl hζ) e he
        exact ⟨i, hi, ζ', h1, h2⟩
      intro m hm
      obtain ⟨j, hj, hmj, ζ', h1, h2⟩ := ho m hm
      exact ⟨ζ', h1, j, hj, hmj, pair_mem_pairSep.mpr ⟨hj, hl h1, h2⟩⟩
  refine ⟨ξ, hξ, fun η hη hlt a ha ζ hζ ↦ ?_⟩
  obtain ⟨i, hi, ζ', h1, h2⟩ := (h.hits (fun j ↦ ∃ ζ', ZFSet.pair ζ' ζ ∈ R ∧ ZFSet.pair ζ' j ∈ Y)
    η hη).mpr (fun m hm ↦ by
      obtain ⟨j, hj, hmj, hjA, hn⟩ := hs η hη hlt ζ (hzero ζ hζ) m hm
      refine ⟨j, hj, hmj, hjA, ?_⟩
      by_contra hno
      exact hn (pair_mem_pairSep.mpr ⟨hj, hζ, fun ζ' _ h1 h2 ↦ hno ⟨ζ', h1, h2⟩⟩)) a ha
  exact ⟨ζ', h1, i, hi, h2⟩

/-- An order with the condition `HitsBelow` for the final segments is robust. -/
theorem Segments.robust (h : Segments A O E T) (hW : W ∈ N) (hR : R ∈ N)
    (hRW : R ⊆ ZFSet.prod W W) (hrefl : ∀ ζ ∈ W, ZFSet.pair ζ ζ ∈ R)
    (htr : ∀ ζ ζ' ζ'', ZFSet.pair ζ ζ' ∈ R → ZFSet.pair ζ' ζ'' ∈ R → ZFSet.pair ζ ζ'' ∈ R)
    (hO : ∃ ξ, ξ ∈ O) (hr : HitsBelow N W R ZFSet.omega E T O) : Robust N A O R := by
  intro Neg hN Pos hNd hPd hNP ξ₀ hex
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hl {ζ ζ' : ZFSet.{u}} (h : ZFSet.pair ζ ζ' ∈ R) := ZFSet.pair_mem_prod.mp (hRW h)
  by_cases hξ₀ : ξ₀ ∈ W
  swap
  · obtain ⟨ξ, hξ⟩ := hO
    exact ⟨ξ, hξ, fun _ _ _ ζ hζ ↦ (hξ₀ (hl hζ).2).elim⟩
  have hξN := trans hW hξ₀
  obtain ⟨ξ, hξ, hs⟩ := hr (ZFSet.pairSep (fun ζ j ↦ (ZFSet.pair ζ ξ₀ ∈ R ∧ ∀ ζ' ∈ W,
      ZFSet.pair ζ' ζ ∈ R → ZFSet.pair j ζ' ∉ Neg) ∨ ∀ θ ∈ W, ZFSet.pair θ ζ ∈ R →
        ZFSet.pair θ ξ₀ ∉ R) W ZFSet.omega) (pairSep_mem (by zfdef) hW hw)
    (fun z hz ↦ by
      obtain ⟨ζ, h1, i, h2, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩)
    (fun ζ ζ' j hle hj ↦ by
      obtain ⟨-, hj, h1⟩ := pair_mem_pairSep.mp hj
      exact pair_mem_pairSep.mpr ⟨(hl hle).1, hj, h1.imp
        (fun h2 ↦ ⟨htr _ _ _ hle h2.1, fun θ hθ h3 ↦ h2.2 θ hθ (htr _ _ _ h3 hle)⟩)
        fun h2 θ hθ h3 ↦ h2 θ hθ (htr _ _ _ h3 hle)⟩) fun ζ hζ e he ↦ by
      by_cases hc : ∃ θ ∈ W, ZFSet.pair θ ζ ∈ R ∧ ZFSet.pair θ ξ₀ ∈ R
      · obtain ⟨θ, -, h1, h2⟩ := hc
        obtain ⟨j, hje, hj, ζ', h3, h4⟩ := (h.often fun j ↦ j ∈ ZFSet.omega ∧
          ∃ ζ', ZFSet.pair ζ' θ ∈ R ∧ ZFSet.pair j ζ' ∈ Pos).mpr (fun m hm ↦ by
            obtain ⟨ζ', h3, j, hj, hmj, h4⟩ := hex θ h2 m hm
            exact ⟨j, hj, hmj, hj, ζ', h3, h4⟩) e he
        exact ⟨ζ', htr _ _ _ h3 h1, j, hje, pair_mem_pairSep.mpr ⟨(hl h3).1, hj, .inl
          ⟨htr _ _ _ h3 h2, fun η _ h5 h6 ↦ hNP _ _ h6 (hPd _ _ _ h4 h5)⟩⟩⟩
      · obtain ⟨j, hje, hj⟩ := (h.often (· ∈ ZFSet.omega)).mpr (fun m hm ↦
          ⟨_, ZFSet.omega_succ hm, ZFSet.mem_insert _ _, ZFSet.omega_succ hm⟩) e he
        exact ⟨ζ, hrefl ζ hζ, j, hje, pair_mem_pairSep.mpr ⟨hζ, hj, .inr fun θ hθ h1 h2 ↦
          hc ⟨θ, hθ, h1, h2⟩⟩⟩
  refine ⟨ξ, hξ, fun η hη hlt ζ hζ m hm ↦ ?_⟩
  obtain ⟨j, hj, hmj, hjA, ζ', h1, h2⟩ := (h.hits _ η hη).mp (fun a ha ↦ by
    obtain ⟨ζ', h1, i, hi, h2⟩ := hs η hη hlt a ha ζ (hl hζ).1
    exact ⟨i, hi, show ∃ ζ', ZFSet.pair ζ' ζ ∈ R ∧ _ from ⟨ζ', h1, h2⟩⟩) m hm
  refine ⟨j, hj, hmj, hjA, fun hn ↦ ?_⟩
  obtain ⟨hζ', -, h3 | h3⟩ := pair_mem_pairSep.mp h2
  · exact h3.2 ζ' hζ' (hrefl ζ' hζ') (hNd _ _ _ hn h1)
  · exact h3 ζ' hζ' (hrefl ζ' hζ') (htr _ _ _ h1 hζ)

/-- Countable subsets of `ω₁` are bounded. -/
theorem exists_subset_aleph1 {K : ZFSet.{u}} (hK : K ∈ N) (hc : IsCountableIn N K)
    (hs : K ⊆ aleph1In N) : ∃ ξ ∈ aleph1In N, K ⊆ ξ :=
  let ⟨ξ, hξ, h⟩ := exists_bound_of_isCountableIn_aleph1 hK hs hc
  ⟨ξ, hξ, h⟩

/-- One index serves for countably many sets. -/
theorem exists_uniform_index {A I W : ZFSet.{u}}
    (hA : A ∈ N) (hI : I ∈ N) (hc : IsCountableIn N I) (hW : W ∈ N)
    (h : ∀ i ∈ I, Often (fun j ↦ ZFSet.pair i j ∈ W) → ∃ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N,
      ξ ∈ η → Hits A η fun j ↦ ZFSet.pair i j ∈ W) :
    ∃ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N, ξ ∈ η → ∀ i ∈ I,
      Often (fun j ↦ ZFSet.pair i j ∈ W) → Hits A η fun j ↦ ZFSet.pair i j ∈ W := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have h1 : aleph1In N ∈ N := aleph1In_mem
  obtain ⟨β, hβ, hb⟩ := exists_bound_of_definable h1 hw (fun K hK ↦ exists_subset_aleph1 hK) hI hc
    (R := fun i ξ ↦ Often (fun j ↦ ZFSet.pair i j ∈ W) → ∀ η ∈ aleph1In N, ξ ∈ η →
      Hits A η fun j ↦ ZFSet.pair i j ∈ W) (by unfold Hits Often; zfdef) fun i hi ↦ by
      by_cases ho : Often fun j ↦ ZFSet.pair i j ∈ W
      · obtain ⟨ξ, hξ, hs⟩ := h i hi ho
        exact ⟨ξ, hξ, fun _ ↦ hs⟩
      · exact ⟨∅, omega_subset_aleph1In ZFSet.omega_zero, fun h ↦ (ho h).elim⟩
  refine ⟨β, hβ, fun η hη hlt i hi ho ↦ ?_⟩
  obtain ⟨γ, hγ, hs⟩ := hb i hi
  exact hs ho η hη ((isOrdinal_aleph1In.mem hη).isTransitive _ hlt hγ)

/-- A narrow sequence meets countably many sets of the model from one index on. -/
theorem Narrow.sections {A I W : ZFSet.{u}} (h : Narrow N A (aleph1In N))
    (hA : A ∈ N) (hI : I ∈ N) (hc : IsCountableIn N I) (hW : W ∈ N) :
    ∃ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N, ξ ∈ η → ∀ i ∈ I,
      Often (fun j ↦ ZFSet.pair i j ∈ W) → Hits A η fun j ↦ ZFSet.pair i j ∈ W := by
  refine exists_uniform_index hA hI hc hW fun i hi ho ↦ ?_
  have hiN := trans hI hi
  obtain ⟨ξ, hξ, hs⟩ := h _ (sep_mem_of_definable (P := fun j ↦ ZFSet.pair i j ∈ W) (by zfdef)
    omega_mem) (ho.mono fun j hj h ↦ ZFSet.mem_sep.mpr ⟨hj, h⟩)
  exact ⟨ξ, hξ, fun η hη hlt ↦ (hs η hη hlt).mono fun j _ h ↦ ⟨h.1, (ZFSet.mem_sep.mp h.2).2⟩⟩

/-- A ccc poset with countable traces is robust for each narrow sequence. -/
theorem Narrow.robust_of_traces (h : Narrow N A (aleph1In N)) (hA : A ∈ N) {Q : ForcingPoset N}
    (hQ : HasCCC N Q) (ht : HasCountableTraces N Q) : Robust N A (aleph1In N) Q.le := by
  have h1 : aleph1In N ∈ N := aleph1In_mem
  obtain ⟨E, -, T, hT, hs⟩ := exists_segments hA h1
  exact hs.robust Q.P_mem Q.le_mem Q.le_subset Q.le_refl (fun _ _ _ h h' ↦ Q.le_trans h h')
    ⟨∅, omega_subset_aleph1In ZFSet.omega_zero⟩ (ht.hitsBelow hQ omega_mem isCountableIn_omega hT h1
      isOrdinal_aleph1In (fun K hK ↦ exists_subset_aleph1 hK) (hs.narrow_iff.mp h))

/-- Countably many test sets give robustness. -/
theorem Narrow.robust_of_test (h : Narrow N A (aleph1In N)) (hA : A ∈ N)
    (ht : ∀ Neg ∈ N, ∀ Pos : ZFSet.{u},
      (∀ j ξ η, ZFSet.pair j ξ ∈ Neg → ZFSet.pair η ξ ∈ R → ZFSet.pair j η ∈ Neg) →
      (∀ j ξ η, ZFSet.pair j ξ ∈ Pos → ZFSet.pair η ξ ∈ R → ZFSet.pair j η ∈ Pos) →
      (∀ j ξ, ZFSet.pair j ξ ∈ Neg → ZFSet.pair j ξ ∉ Pos) →
      ∀ ξ₀, (∀ ξ, ZFSet.pair ξ ξ₀ ∈ R → ∀ m ∈ ZFSet.omega.{u},
        ∃ η, ZFSet.pair η ξ ∈ R ∧ ∃ j ∈ ZFSet.omega.{u}, m ∈ j ∧ ZFSet.pair j η ∈ Pos) →
      ∃ V ∈ N, ∃ W ∈ N, ∀ a : ZFSet.{u}, Hechler.Meets V (finSeqs ZFSet.omega) a →
        Hechler.Meets W (finSeqs ZFSet.omega) a → ∀ ξ, ZFSet.pair ξ ξ₀ ∈ R →
          ∀ m ∈ ZFSet.omega.{u}, ∃ j ∈ a, m ∈ j ∧ ZFSet.pair j ξ ∉ Neg) :
    Robust N A (aleph1In N) R := by
  intro Neg hn Pos h1 h2 h3 ξ₀ h4
  obtain ⟨V, hV, W, hW, ht⟩ := ht Neg hn Pos h1 h2 h3 ξ₀ h4
  have hF := finSeqs_mem_of_mem (omega_mem (M := N))
  obtain ⟨ξ₁, hξ₁, hc₁⟩ := h.sections hA hF isCountableIn_finSeqs_omega hV
  obtain ⟨ξ₂, hξ₂, hc₂⟩ := h.sections hA hF isCountableIn_finSeqs_omega hW
  have ho := isOrdinal_aleph1In (M := N)
  obtain ⟨ξ, hξ, hs₁, hs₂⟩ : ∃ ξ ∈ aleph1In N, ξ₁ ⊆ ξ ∧ ξ₂ ⊆ ξ := by
    rcases (ho.mem hξ₁).subset_total (ho.mem hξ₂) with h | h
    exacts [⟨ξ₂, hξ₂, h, subset_rfl⟩, ⟨ξ₁, hξ₁, subset_rfl, h⟩]
  refine ⟨ξ, hξ, fun η hη hlt ζ hζ m hm ↦ ?_⟩
  have hs {ξ' : ZFSet.{u}} (hξ' : ξ' ∈ aleph1In N) (hs : ξ' ⊆ ξ) : ξ' ∈ η :=
    (ho.mem hξ').mem_of_subset_of_mem (ho.mem hη) hs hlt
  obtain ⟨j, hj, hmj, hn⟩ := ht (ZFSet.sep (fun j ↦ ZFSet.pair η j ∈ A) ZFSet.omega)
    (fun i hi hio ↦ (hc₁ η hη (hs hξ₁ hs₁) i hi hio).mono
      fun j hj h ↦ ⟨ZFSet.mem_sep.mpr ⟨hj, h.1⟩, h.2⟩)
    (fun i hi hio ↦ (hc₂ η hη (hs hξ₂ hs₂) i hi hio).mono
      fun j hj h ↦ ⟨ZFSet.mem_sep.mpr ⟨hj, h.1⟩, h.2⟩) ζ hζ m hm
  obtain ⟨hj, hjA⟩ := ZFSet.mem_sep.mp hj
  exact ⟨j, hj, hmj, hjA, hn⟩

end Model

end Tower

namespace FSFrame

open Tower

variable {M : CTM.{u}} (I : FSFrame M.carrier) {book A α β O : ZFSet.{u}} {hb : book ∈ M.carrier}
  {hbf : ZFSet.IsFunc I.L I.names book} {G : Set ZFSet.{u}}

private theorem hitsBelow {E T : ZFSet.{u}} (hs : Segments A O E T) {hβ : β ∈ I.L}
    (hgood : I.Good β (I.le book β) (apply book β)) {K : Set ZFSet.{u}}
    (hK : IsGeneric (I.before hb hbf hβ) K) (hr : Robust (M.extend _ hK).carrier A O
      (I.eval (apply book β) (genericSet (I.before hb hbf hβ) K))) :
    HitsBelow (M.extend _ hK).carrier I.W
      (I.eval (apply book β) (genericSet (I.before hb hbf hβ) K)) ZFSet.omega E T O := by
  let Q := I.stagePoset hb hbf (ZFSet.mem_insert_of_mem _ hβ) (apply_mem_codomain hbf hβ) hgood hK
  exact hs.hitsBelow (subset_genericExtension _ hK.one_mem I.W_mem) Q.le_mem nameValue_subset
    Q.le_refl (fun _ _ _ h h' ↦ Q.le_trans h h') Q.le_one hr

/-- A successor stage with a robust iterand keeps a narrow sequence. -/
theorem narrow_succ {hβ : β ∈ I.L} {hα : insert β β ∈ insert I.L I.L} (hA : A ∈ M.carrier)
    (hO : O ∈ M.carrier) (hG : IsGeneric (I.poset book hb hbf (insert β β) hα) G)
    (hK : IsGeneric (I.before hb hbf hβ) (I.res G β))
    (h : ¬ I.Good β (I.le book β) (apply book β) → Narrow (M.extend _ hK).carrier A O)
    (hr : I.Good β (I.le book β) (apply book β) → Robust (M.extend _ hK).carrier A O
      (I.eval (apply book β) (genericSet (I.before hb hbf hβ) (I.res G β)))) :
    Narrow (M.extend _ hG).carrier A O := by
  obtain ⟨E, hE, T, hT, hs⟩ := exists_segments hA hO
  exact hs.narrow_iff.mpr (I.eventuallyHits_succ omega_mem hE hT hG hK
    (fun hb ↦ hs.narrow_iff.mp (h hb)) fun hgood ↦ I.hitsBelow hs hgood hK (hr hgood))

/-- **Narrow sequences in iterations.** A narrow sequence of the ground model remains narrow at each
stage of a finite support iteration if each iterand is robust for it. -/
theorem narrow (hccc : ∀ γ (hγ : γ ∈ insert I.L I.L), HasCCC M.carrier (I.poset book hb hbf γ hγ))
    (hA : A ∈ M.carrier) (h0 : Narrow M.carrier A (aleph1In M.carrier))
    (hstep : ∀ β, ∀ hβ : β ∈ I.L, I.Good β (I.le book β) (apply book β) →
      ∀ K, ∀ hK : IsGeneric (I.before hb hbf hβ) K,
        Narrow (M.extend _ hK).carrier A (aleph1In M.carrier) →
          Robust (M.extend _ hK).carrier A (aleph1In M.carrier)
            (I.eval (apply book β) (genericSet (I.before hb hbf hβ) K)))
    (hα : α ∈ insert I.L I.L) (hG : IsGeneric (I.poset book hb hbf α hα) G) :
    Narrow (M.extend _ hG).carrier A (aleph1In M.carrier) := by
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  obtain ⟨E, hE, T, hT, hs⟩ := exists_segments hA h1
  refine hs.narrow_iff.mpr (I.eventuallyHits (ι := Unit) hα (fun γ hγ _ ↦ hccc γ hγ) hG omega_mem
    isCountableIn_omega (fun _ ↦ hE) (fun _ ↦ hT) h1 isOrdinal_aleph1In ?_
    (fun _ ↦ hs.narrow_iff.mp h0) (fun β hβ _ hgood hK h _ ↦
      I.hitsBelow hs hgood hK (hstep β hβ hgood _ hK (hs.narrow_iff.mpr (h ())))) ())
  rw [← ccc_aleph1In_eq M _ (hccc α hα) hG]
  exact fun K hK ↦ exists_subset_aleph1 hK

end FSFrame

namespace Tower

variable (M : CTM.{u}) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)

/-- An iterand with countable traces is robust for each narrow sequence. -/
theorem robust_of_countableTraces {A β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier)
    (hgood : FSStageGood M.carrier β (fsIterLe M.carrier book β) (apply book β))
    {K : Set ZFSet.{u}} (hK : IsGeneric (fsIterPoset M.carrier book hb hbf β
      (ZFSet.mem_insert_of_mem _ hβ)) K)
    (ht : CountableTraces (aleph1In M.carrier) (fsEvalRel M.carrier (apply book β)
      (genericSet (fsIterPoset M.carrier book hb hbf β (ZFSet.mem_insert_of_mem _ hβ)) K)))
    (hA : A ∈ (M.extend _ hK).carrier)
    (h : Narrow (M.extend _ hK).carrier A (aleph1In M.carrier)) :
    Robust (M.extend _ hK).carrier A (aleph1In M.carrier) (fsEvalRel M.carrier (apply book β)
      (genericSet (fsIterPoset M.carrier book hb hbf β (ZFSet.mem_insert_of_mem _ hβ)) K)) := by
  obtain ⟨hQ, hQt⟩ := fsStagePoset_traces M hb hbf hβ hgood hK ht
  rw [← ccc_aleph1In_eq M _ (fsIter_hasCCC M hb hbf β (ZFSet.mem_insert_of_mem _ hβ)) hK] at h ⊢
  exact h.robust_of_traces hA hQ hQt

/-- A narrow sequence of the ground model remains narrow at every stage of an iteration whose
iterands are robust or have countable traces. -/
theorem narrow_iteration {A : ZFSet.{u}} (hA : A ∈ M.carrier)
    (h0 : Narrow M.carrier A (aleph1In M.carrier))
    (hbook : ∀ (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier),
      FSStageGood M.carrier β (fsIterLe M.carrier book β) (apply book β) ∧
      ∀ (K : Set ZFSet.{u})
        (hK : IsGeneric (fsIterPoset M.carrier book hb hbf β (ZFSet.mem_insert_of_mem _ hβ)) K),
        CountableTraces (aleph1In M.carrier) (fsEvalRel M.carrier (apply book β)
          (genericSet (fsIterPoset M.carrier book hb hbf β (ZFSet.mem_insert_of_mem _ hβ)) K)) ∨
        (Narrow (M.extend _ hK).carrier A (aleph1In M.carrier) →
          Robust (M.extend _ hK).carrier A (aleph1In M.carrier) (fsEvalRel M.carrier (apply book β)
            (genericSet (fsIterPoset M.carrier book hb hbf β (ZFSet.mem_insert_of_mem _ hβ)) K))))
    (α : ZFSet.{u}) (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (G : Set ZFSet.{u}) (hG : IsGeneric (fsIterPoset M.carrier book hb hbf α hα) G) :
    Narrow (M.extend _ hG).carrier A (aleph1In M.carrier) := by
  refine (fsFrame M.carrier).narrow (hb := hb) (hbf := hbf) (fsIter_hasCCC M hb hbf) hA h0
    (fun β hβ hgood K hK hN ↦ ?_) hα hG
  rcases (hbook β hβ).2 K hK with ht | hr
  · exact robust_of_countableTraces M hb hbf hβ hgood hK ht
      (subset_genericExtension _ hK.one_mem hA) hN
  · exact hr hN

end Tower

end TopologyByExample.Forcing
