/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.IncreasingFamilies
public import TopologyByExample.Forcing.Iteration.FiniteSupport.Kept
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Unbounded families in finite support iterations

An increasing unbounded family of functions, whose length is an ordinal in which countable sets are
bounded, remains unbounded in a finite support iteration if each iterand keeps it. This is an
instance of `EventuallyHits`: the large sets are the total relations between natural numbers, and
the final segments of the member with index `η` have to be hit from some point on.

* `CanjarIteration.KeepsFamily`: for each name of a total relation there is a member of the family
  such that no condition forces the two to be disjoint from some point on.
* `FSFrame.unbounded`: a finite support iteration of such orders keeps the family unbounded.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace CanjarIteration

/-- If `D` is a name for a total relation between natural numbers, for the order `R` on `W`, then
there is a member of the family `B` such that each condition is compatible with conditions which
force arbitrarily large common elements of the two. -/
@[expose] def KeepsFamily (N : Set ZFSet.{u}) (W R O B : ZFSet.{u}) : Prop :=
  ∀ D ∈ N, (∀ ξ ∈ W, ∀ n ∈ ZFSet.omega.{u}, ∃ η ∈ W, ZFSet.pair η ξ ∈ R ∧ ∃ v ∈ ZFSet.omega.{u},
      ZFSet.pair η (ZFSet.pair n v) ∈ D) →
    ∃ ρ ∈ O, ∀ ξ ∈ W, ∀ m ∈ ZFSet.omega.{u}, ∃ n ∈ ZFSet.omega.{u}, m ⊆ n ∧
      ∃ η ∈ W, ∃ v ∈ ZFSet.omega.{u}, ZFSet.pair η (ZFSet.pair n v) ∈ D ∧
        ZFSet.pair ρ (ZFSet.pair n v) ∈ B ∧ ∃ ζ ∈ W, ZFSet.pair ζ η ∈ R ∧ ZFSet.pair ζ ξ ∈ R

/-- The members of `E` are the columns of the product of the natural numbers with themselves, and
`T` relates each `η ∈ O` to the final segments of the members of `B` whose indices are related to
`η` by `L`. -/
structure Columns (B J L O E T : ZFSet.{u}) : Prop where
  total : ∀ P : ZFSet.{u} → Prop, (∀ e ∈ E, ∃ i ∈ e, P i) ↔
    ∀ n ∈ ZFSet.omega.{u}, ∃ v ∈ ZFSet.omega.{u}, P (ZFSet.pair n v)
  hits : ∀ P : ZFSet.{u} → Prop, ∀ η ∈ O, (∀ a, ZFSet.pair η a ∈ T → ∃ i ∈ a, P i) ↔
    ∀ j ∈ J, ZFSet.pair η j ∈ L → Hits B j fun n v ↦ P (ZFSet.pair n v)

variable {N : Set ZFSet.{u}} [TransitiveModel N] {B J L O E T W R : ZFSet.{u}}

theorem exists_columns (hB : B ∈ N) (hJ : J ∈ N) (hL : L ∈ N) (hO : O ∈ N) :
    ∃ E ∈ N, ∃ T ∈ N, Columns B J L O E T := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hww := prod_mem hw hw
  have hp := powersetIn_mem hww
  refine ⟨ZFSet.sep (fun e ↦ ∃ n ∈ ZFSet.omega.{u}, ∀ i ∈ ZFSet.prod ZFSet.omega ZFSet.omega,
      i ∈ e ↔ ∃ v ∈ ZFSet.omega.{u}, i = ZFSet.pair n v) (powersetIn N (ZFSet.prod ZFSet.omega
        ZFSet.omega)), sep_mem_of_definable (by zfdef) hp,
    ZFSet.pairSep (fun η a ↦ ∃ j ∈ J, ZFSet.pair η j ∈ L ∧ ∃ m ∈ ZFSet.omega.{u},
      ∀ i ∈ ZFSet.prod ZFSet.omega ZFSet.omega, i ∈ a ↔ ∃ n ∈ ZFSet.omega.{u},
        ∃ v ∈ ZFSet.omega.{u}, i = ZFSet.pair n v ∧ m ⊆ n ∧ ZFSet.pair j i ∈ B) O
      (powersetIn N (ZFSet.prod ZFSet.omega ZFSet.omega)),
    pairSep_mem (by zfdef) hO hp, fun P ↦ ⟨fun h n hn ↦ ?_, fun h e he ↦ ?_⟩,
    fun P η hη ↦ ⟨fun h j hj hηj m hm ↦ ?_, fun h a ha ↦ ?_⟩⟩
  · have hnN := trans hw hn
    obtain ⟨i, hi, hP⟩ := h (ZFSet.sep (fun i ↦ ∃ v ∈ ZFSet.omega.{u}, i = ZFSet.pair n v)
      (ZFSet.prod ZFSet.omega ZFSet.omega)) (ZFSet.mem_sep.mpr ⟨(mem_powersetIn hww).mpr
        ⟨sep_mem_of_definable (by zfdef) hww, ZFSet.sep_subset⟩, n, hn,
          fun i hi ↦ ZFSet.mem_sep.trans (and_iff_right hi)⟩)
    obtain ⟨-, v, hv, rfl⟩ := ZFSet.mem_sep.mp hi
    exact ⟨v, hv, hP⟩
  · obtain ⟨-, n, hn, he⟩ := ZFSet.mem_sep.mp he
    obtain ⟨v, hv, hP⟩ := h n hn
    exact ⟨_, (he _ (ZFSet.pair_mem_prod.mpr ⟨hn, hv⟩)).mpr ⟨v, hv, rfl⟩, hP⟩
  · have hmN := trans hw hm
    have hjN := trans hJ hj
    obtain ⟨i, hi, hP⟩ := h (ZFSet.sep (fun i ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ v ∈ ZFSet.omega.{u},
        i = ZFSet.pair n v ∧ m ⊆ n ∧ ZFSet.pair j i ∈ B) (ZFSet.prod ZFSet.omega ZFSet.omega))
      (pair_mem_pairSep.mpr ⟨hη, (mem_powersetIn hww).mpr
        ⟨sep_mem_of_definable (by zfdef) hww, ZFSet.sep_subset⟩, j, hj, hηj, m, hm,
          fun i hi ↦ ZFSet.mem_sep.trans (and_iff_right hi)⟩)
    obtain ⟨-, n, hn, v, hv, rfl, hmn, hiB⟩ := ZFSet.mem_sep.mp hi
    exact ⟨n, hn, hmn, v, hv, hP, hiB⟩
  · obtain ⟨-, -, j, hj, hηj, m, hm, ha⟩ := pair_mem_pairSep.mp ha
    obtain ⟨n, hn, hmn, v, hv, hP, hB⟩ := h j hj hηj m hm
    exact ⟨_, (ha _ (ZFSet.pair_mem_prod.mpr ⟨hn, hv⟩)).mpr ⟨n, hn, v, hv, rfl, hmn, hB⟩, hP⟩

private theorem Columns.hits_iff (h : Columns B O (idFunc O) O E T) (P : ZFSet.{u} → Prop)
    {η : ZFSet.{u}} (hη : η ∈ O) : (∀ a, ZFSet.pair η a ∈ T → ∃ i ∈ a, P i) ↔
      Hits B η fun n v ↦ P (ZFSet.pair n v) :=
  (h.hits P η hη).trans ⟨fun h ↦ h η hη (pair_mem_idFunc.mpr ⟨hη, rfl⟩),
    fun h _ _ hj ↦ (pair_mem_idFunc.mp hj).2 ▸ h⟩

private theorem Columns.unbounded_iff (h : Columns B O (idFunc O) O E T) (hinc : Increasing O B)
    (hOl : ∀ ξ ∈ O, insert ξ ξ ∈ O) :
    Unbounded N O B ↔ EventuallyHits N (ZFSet.prod ZFSet.omega ZFSet.omega) E T O := by
  constructor
  · intro hB D hD _ hl
    obtain ⟨ξ, hξ, hs⟩ := hB D hD ((h.total _).mp hl)
    exact ⟨ξ, hξ, fun η hη hlt ↦ (h.hits_iff _ hη).mpr (Hits.up hinc hξ hη hlt hs)⟩
  · intro hT D hD hl
    obtain ⟨ξ, hξ, hs⟩ := hT (D ∩ ZFSet.prod ZFSet.omega ZFSet.omega)
      (inter_mem hD (prod_mem omega_mem omega_mem)) (fun _ h ↦ (ZFSet.mem_inter.mp h).2)
      ((h.total _).mpr fun n hn ↦ (hl n hn).imp fun v hv ↦
        ⟨hv.1, ZFSet.mem_inter.mpr ⟨hv.2, ZFSet.pair_mem_prod.mpr ⟨hn, hv.1⟩⟩⟩)
    exact ⟨_, hOl ξ hξ, ((h.hits_iff _ (hOl ξ hξ)).mp (hs _ (hOl ξ hξ) (ZFSet.mem_insert _ _))).mono
      fun _ _ _ _ h ↦ (ZFSet.mem_inter.mp h).1⟩

omit [TransitiveModel N] in
private theorem Columns.hitsBelow (h : Columns B O (idFunc O) O E T) (hinc : Increasing O B)
    (hRW : R ⊆ ZFSet.prod W W) (hr : KeepsFamily N W R O B) :
    HitsBelow N W R (ZFSet.prod ZFSet.omega ZFSet.omega) E T O := by
  intro Y hY hYs hYd hYl
  obtain ⟨ρ, hρ, hs⟩ := hr Y hY fun ξ hξ ↦ by
    have h1 := (h.total fun i ↦ ∃ η, ZFSet.pair η ξ ∈ R ∧ ZFSet.pair η i ∈ Y).mp fun e he ↦ by
      obtain ⟨η, h1, i, hi, h2⟩ := hYl ξ hξ e he
      exact ⟨i, hi, η, h1, h2⟩
    intro n hn
    obtain ⟨v, hv, η, h2, h3⟩ := h1 n hn
    exact ⟨η, (ZFSet.pair_mem_prod.mp (hRW h2)).1, h2, v, hv, h3⟩
  refine ⟨ρ, hρ, fun η hη hlt a ha ζ hζ ↦ ?_⟩
  have h1 : Hits B ρ fun n v ↦ ∃ θ, ZFSet.pair θ ζ ∈ R ∧ ZFSet.pair θ (ZFSet.pair n v) ∈ Y := by
    intro m hm
    obtain ⟨n, hn, hmn, ξ, -, v, hv, hD, hB, θ, -, h1, h2⟩ := hs ζ hζ m hm
    exact ⟨n, hn, hmn, v, hv, ⟨θ, h2, hYd _ _ _ h1 hD⟩, hB⟩
  obtain ⟨i, hi, θ, h1, h2⟩ := (h.hits_iff (fun i ↦ ∃ θ, ZFSet.pair θ ζ ∈ R ∧ ZFSet.pair θ i ∈ Y)
    hη).mpr (h1.up hinc hρ hη hlt) a ha
  exact ⟨θ, h1, i, hi, h2⟩

end CanjarIteration

open CanjarIteration

/-- **Unbounded families in iterations.** An increasing unbounded family of the ground model remains
unbounded at each stage of a finite support iteration if each iterand keeps it. The length `O` of
the family is a limit ordinal, and its countable subsets in the extension have to be bounded. -/
theorem FSFrame.unbounded {M : CTM.{u}} (I : FSFrame M.carrier) {book B O α : ZFSet.{u}}
    {hb : book ∈ M.carrier} {hbf : ZFSet.IsFunc I.L I.names book}
    (hccc : ∀ γ (hγ : γ ∈ insert I.L I.L), HasCCC M.carrier (I.poset book hb hbf γ hγ))
    (hB : B ∈ M.carrier) (hO : O ∈ M.carrier) (hOo : ZFSet.IsOrdinal O)
    (hOl : ∀ ξ ∈ O, insert ξ ξ ∈ O) (hinc : Increasing O B) (h0 : Unbounded M.carrier O B)
    (hstep : ∀ β, ∀ hβ : β ∈ I.L, I.Good β (I.le book β) (apply book β) →
      ∀ K, ∀ hK : IsGeneric (I.before hb hbf hβ) K, Unbounded (M.extend _ hK).carrier O B →
        KeepsFamily (M.extend _ hK).carrier I.W
          (I.eval (apply book β) (genericSet (I.before hb hbf hβ) K)) O B)
    (hα : α ∈ insert I.L I.L) {G : Set ZFSet.{u}} (hG : IsGeneric (I.poset book hb hbf α hα) G)
    (hOb : ∀ K ∈ (M.extend _ hG).carrier, IsCountableIn (M.extend _ hG).carrier K → K ⊆ O →
      ∃ ξ ∈ O, K ⊆ ξ) : Unbounded (M.extend _ hG).carrier O B := by
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  obtain ⟨E, hE, T, hT, hs⟩ := exists_columns hB hO (idFunc_mem hO) hO
  exact (hs.unbounded_iff hinc hOl).mpr (I.eventuallyHits (ι := Unit) hα (fun γ hγ _ ↦ hccc γ hγ)
    hG (prod_mem hw hw) (isCountableIn_prod hw hw isCountableIn_omega isCountableIn_omega)
    (fun _ ↦ hE) (fun _ ↦ hT) hO hOo hOb (fun _ ↦ (hs.unbounded_iff hinc hOl).mp h0)
    (fun β hβ _ hgood hK h _ ↦ hs.hitsBelow hinc nameValue_subset
      (hstep β hβ hgood _ hK ((hs.unbounded_iff hinc hOl).mpr (h ())))) ())

end TopologyByExample.Forcing
