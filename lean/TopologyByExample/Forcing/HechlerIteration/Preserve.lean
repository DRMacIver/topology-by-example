/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerIteration.Cond
public import TopologyByExample.Forcing.HechlerIteration.Ground
public import TopologyByExample.Forcing.Iteration.FiniteSupport.Narrow

/-!
# Preservation of an eventually splitting sequence

A ground model sequence of length `ω₁` that eventually splits every infinite set of natural
numbers consists of two narrow sequences, given by its members and by their complements. So it keeps
this property in a finite support iteration if each iterand is robust for narrow sequences.

* `FSFrame.eventuallySplits`: the general statement.
* `Hechler.eventuallySplits_iteration`: iterations of Hechler forcing, which is robust because
  countably many sets test it (`TopologyByExample.Forcing.HechlerIteration.Step`).
* `Hechler.IsCode`: names for sets of natural numbers as sets of pairs of a number and a condition.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Tower

namespace Hechler

section Poset

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A set of pairs of a natural number and a condition, used as a name for a set of natural
numbers. -/
structure IsCode (P : ForcingPoset M) (Γ : ZFSet.{u}) : Prop where
  mem : Γ ∈ M
  sub : ∀ j q, ZFSet.pair j q ∈ Γ → j ∈ ZFSet.omega.{u} ∧ q ∈ P.P

/-- A condition that decides which members of `B` above `m` are excluded. -/
theorem IsCode.exists_avoid {P : ForcingPoset M} {Γ : ZFSet.{u}} (h : IsCode P Γ)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) {B m p : ZFSet.{u}} (hB : B ∈ M)
    (hm : m ∈ ZFSet.omega.{u}) (hp : p ∈ G)
    (hav : ∀ j ∈ ZFSet.omega.{u}, m ∈ j → j ∈ B → ∀ q ∈ G, ZFSet.pair j q ∉ Γ) :
    ∃ r ∈ G, P.Le r p ∧ ∀ j ∈ ZFSet.omega.{u}, m ∈ j → j ∈ B → ∀ q, ZFSet.pair j q ∈ Γ →
      ¬ P.Compat r q := by
  let E := ZFSet.sep (fun r ↦ ∃ j ∈ ZFSet.omega.{u}, m ∈ j ∧ j ∈ B ∧ ∃ q ∈ P.P,
    ZFSet.pair j q ∈ Γ ∧ ZFSet.pair r q ∈ P.le) P.P
  have hE : E ∈ M := by
    have hraw := PureDelta0.bex.{u} 1 ((PureDelta0.mem 3 0).and ((PureDelta0.mem 0 4).and
      (PureDelta0.bex 5 ((PureDelta0.pair_mem 1 0 7).and (PureDelta0.pair_mem 2 0 8)))))
    exact sep_mem_of_definable ((hraw.toDefinable1 (M := M) [ZFSet.omega, m, B, P.P, Γ, P.le] (by
      simp [omega_mem, trans omega_mem hm, hB, P.P_mem, h.mem, P.le_mem])).of_iff
        fun _ _ ↦ Iff.rfl) P.P_mem
  obtain ⟨r, hr, hrp, hav'⟩ := exists_cond_avoiding_of_generic P hG hp hE fun r hr hrG ↦ by
    obtain ⟨hrP, j, hj, hmj, hjB, q, hq, hjq, hle⟩ := ZFSet.mem_sep.mp hr
    exact hav j hj hmj hjB q (hG.upward hrG hq hle) hjq
  refine ⟨r, hr, hrp, fun j hj hmj hjB q hjq ⟨s, hs, hsr, hsq⟩ ↦ ?_⟩
  exact hav' s hs hsr (ZFSet.mem_sep.mpr ⟨hs, j, hj, hmj, hjB, q, (h.sub j q hjq).2, hjq, hsq⟩)

/-- A condition that forces the named set to be infinite. -/
theorem IsCode.exists_forces_often {P : ForcingPoset M} {Γ : ZFSet.{u}} (h : IsCode P Γ)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (ho : Often fun j ↦ ∃ q ∈ G, ZFSet.pair j q ∈ Γ) :
    ∃ p ∈ G, ∀ m ∈ ZFSet.omega.{u}, ∀ r ∈ P.P, P.Le r p → ∃ j ∈ ZFSet.omega.{u}, m ∈ j ∧
      ∃ q, ZFSet.pair j q ∈ Γ ∧ P.Compat r q := by
  let E := ZFSet.sep (fun r ↦ ∃ m ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u}, m ∈ j → ∀ q ∈ P.P,
    ZFSet.pair j q ∈ Γ → ¬ ∃ s ∈ P.P, ZFSet.pair s r ∈ P.le ∧ ZFSet.pair s q ∈ P.le) P.P
  have hE : E ∈ M := by
    have hraw := PureDelta0.bex.{u} 1 (PureDelta0.ball 2 ((PureDelta0.mem 1 0).imp
      (PureDelta0.ball 4 ((PureDelta0.pair_mem 1 0 6).imp (PureDelta0.bex 5
        ((PureDelta0.pair_mem 0 4 8).and (PureDelta0.pair_mem 0 1 8))).not))))
    exact sep_mem_of_definable ((hraw.toDefinable1 (M := M) [ZFSet.omega, P.P, Γ, P.le] (by
      simp [omega_mem, P.P_mem, h.mem, P.le_mem])).of_iff fun _ _ ↦ Iff.rfl) P.P_mem
  obtain ⟨p, hp, -, hav⟩ := exists_cond_avoiding_of_generic P hG hG.one_mem hE
    fun r hr hrG ↦ by
      obtain ⟨-, m, hm, hno⟩ := ZFSet.mem_sep.mp hr
      obtain ⟨j, hj, hmj, q, hq, hjq⟩ := ho m hm
      obtain ⟨s, hs, hsr, hsq⟩ := hG.directed hrG hq
      exact hno j hj hmj q (hG.subset hq) hjq ⟨s, hG.subset hs, hsr, hsq⟩
  refine ⟨p, hp, fun m hm r hr hrp ↦ ?_⟩
  by_contra hno
  refine hav r hr hrp (ZFSet.mem_sep.mpr ⟨hr, m, hm, fun j hj hmj q hq hjq hs ↦ ?_⟩)
  exact hno ⟨j, hj, hmj, q, hjq, hs⟩

end Poset

section Splitting

variable {N : Set ZFSet.{u}} [TransitiveModel N] {A O : ZFSet.{u}}

omit [TransitiveModel N] in
/-- An eventually splitting sequence is a narrow sequence whose complements are also narrow. -/
theorem eventuallySplits_iff (hO : ZFSet.IsOrdinal O) : EventuallySplits N A O ↔
    Narrow N A O ∧ Narrow N (ZFSet.prod O ZFSet.omega \ A) O := by
  have hm {η j : ZFSet.{u}} (hη : η ∈ O) (hj : j ∈ ZFSet.omega.{u}) :
      ZFSet.pair η j ∈ ZFSet.prod O ZFSet.omega \ A ↔ ZFSet.pair η j ∉ A := by
    simp [ZFSet.mem_sdiff, hη, hj]
  refine ⟨fun h ↦ ⟨fun x hx ho ↦ ?_, fun x hx ho ↦ ?_⟩, fun ⟨h1, h2⟩ x hx ho ↦ ?_⟩
  · obtain ⟨ξ, hξ, h⟩ := h x hx ho
    exact ⟨ξ, hξ, fun η hη hlt ↦ (h η hη hlt).1⟩
  · obtain ⟨ξ, hξ, h⟩ := h x hx ho
    exact ⟨ξ, hξ, fun η hη hlt ↦ (h η hη hlt).2.mono fun j hj h ↦ ⟨(hm hη hj).mpr h.1, h.2⟩⟩
  · obtain ⟨ξ₁, hξ₁, h1⟩ := h1 x hx ho
    obtain ⟨ξ₂, hξ₂, h2⟩ := h2 x hx ho
    obtain ⟨ξ, hξ, hs₁, hs₂⟩ : ∃ ξ ∈ O, ξ₁ ⊆ ξ ∧ ξ₂ ⊆ ξ := by
      rcases (hO.mem hξ₁).subset_total (hO.mem hξ₂) with h | h
      exacts [⟨ξ₂, hξ₂, h, subset_rfl⟩, ⟨ξ₁, hξ₁, subset_rfl, h⟩]
    refine ⟨ξ, hξ, fun η hη hlt ↦ ⟨h1 η hη ?_, (h2 η hη ?_).mono fun j hj h ↦
      ⟨(hm hη hj).mp h.1, h.2⟩⟩⟩
    exacts [(hO.mem hξ₁).mem_of_subset_of_mem (hO.mem hη) hs₁ hlt,
      (hO.mem hξ₂).mem_of_subset_of_mem (hO.mem hη) hs₂ hlt]

/-- Hechler forcing is robust for each narrow sequence. -/
theorem IsCopy.robust {R e : ZFSet.{u}} (hc : IsCopy N R O e) (hO : O ∈ N) (he : e ∈ N)
    (hR : R ⊆ ZFSet.prod O O) (hA : A ∈ N) (h : Narrow N A (aleph1In N)) :
    Robust N A (aleph1In N) R :=
  h.robust_of_test hA fun _ hn _ hnm hpm hnp _ hex ↦
    exists_test_sets hc hO he hn hnm hpm hnp hR hex

end Splitting

end Hechler

open Hechler

namespace FSFrame

variable {M : CTM.{u}} (I : FSFrame M.carrier) {book A α β : ZFSet.{u}} {hb : book ∈ M.carrier}
  {hbf : ZFSet.IsFunc I.L I.names book} {G : Set ZFSet.{u}}

/-- A successor stage keeps an eventually splitting sequence if the iterand is robust for the narrow
sequences of the extension by the earlier stages. -/
theorem eventuallySplits_succ {hβ : β ∈ I.L} {hα : insert β β ∈ insert I.L I.L}
    (hA : A ∈ M.carrier) (hccc : HasCCC M.carrier (I.before hb hbf hβ))
    (hG : IsGeneric (I.poset book hb hbf (insert β β) hα) G)
    (hK : IsGeneric (I.before hb hbf hβ) (I.res G β))
    (h : EventuallySplits (M.extend _ hK).carrier A (aleph1In M.carrier))
    (hr : I.Good β (I.le book β) (apply book β) → ∀ B ∈ (M.extend _ hK).carrier,
      Narrow (M.extend _ hK).carrier B (aleph1In (M.extend _ hK).carrier) →
        Robust (M.extend _ hK).carrier B (aleph1In (M.extend _ hK).carrier)
          (I.eval (apply book β) (genericSet (I.before hb hbf hβ) (I.res G β)))) :
    EventuallySplits (M.extend _ hG).carrier A (aleph1In M.carrier) := by
  have h' (B : ZFSet.{u}) (hB : B ∈ M.carrier)
      (h : Narrow (M.extend _ hK).carrier B (aleph1In M.carrier)) :
      Narrow (M.extend _ hG).carrier B (aleph1In M.carrier) := by
    refine I.narrow_succ hB aleph1In_mem hG hK (fun _ ↦ h) fun hgood ↦ ?_
    rw [← ccc_aleph1In_eq M _ hccc hK] at h ⊢
    exact hr hgood B (subset_genericExtension _ hK.one_mem hB) h
  rw [eventuallySplits_iff isOrdinal_aleph1In] at h ⊢
  exact ⟨h' A hA h.1, h' _ (sdiff_mem (prod_mem aleph1In_mem omega_mem) hA) h.2⟩

/-- **Splitting in iterations.** An eventually splitting sequence of the ground model remains
eventually splitting at each stage of a finite support iteration if each iterand is robust for the
narrow sequences of the extension by the earlier stages. -/
theorem eventuallySplits
    (hccc : ∀ γ (hγ : γ ∈ insert I.L I.L), HasCCC M.carrier (I.poset book hb hbf γ hγ))
    (hA : A ∈ M.carrier) (h0 : EventuallySplits M.carrier A (aleph1In M.carrier))
    (hstep : ∀ β, ∀ hβ : β ∈ I.L, I.Good β (I.le book β) (apply book β) →
      ∀ K, ∀ hK : IsGeneric (I.before hb hbf hβ) K, ∀ B ∈ (M.extend _ hK).carrier,
        Narrow (M.extend _ hK).carrier B (aleph1In (M.extend _ hK).carrier) →
          Robust (M.extend _ hK).carrier B (aleph1In (M.extend _ hK).carrier)
            (I.eval (apply book β) (genericSet (I.before hb hbf hβ) K)))
    (hα : α ∈ insert I.L I.L) (hG : IsGeneric (I.poset book hb hbf α hα) G) :
    EventuallySplits (M.extend _ hG).carrier A (aleph1In M.carrier) := by
  have h (B : ZFSet.{u}) (hB : B ∈ M.carrier) (h0 : Narrow M.carrier B (aleph1In M.carrier)) :
      Narrow (M.extend _ hG).carrier B (aleph1In M.carrier) := by
    refine I.narrow hccc hB h0 (fun β hβ hgood K hK ↦ ?_) hα hG
    rw [← ccc_aleph1In_eq M _ (hccc β (ZFSet.mem_insert_of_mem _ hβ)) hK]
    exact hstep β hβ hgood K hK B (subset_genericExtension _ hK.one_mem hB)
  rw [eventuallySplits_iff isOrdinal_aleph1In] at h0 ⊢
  exact ⟨h A hA h0.1, h _ (sdiff_mem (prod_mem aleph1In_mem omega_mem) hA) h0.2⟩

end FSFrame

namespace Hechler

/-- An eventually splitting sequence of the ground model remains eventually splitting at every
stage of an iteration of Hechler forcing. -/
theorem eventuallySplits_iteration (M : CTM.{u}) {book A : ZFSet.{u}} (hb : book ∈ M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book) (hA : A ∈ M.carrier)
    (h0 : EventuallySplits M.carrier A (aleph1In M.carrier))
    (hbook : ∀ (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier),
      FSStageGood M.carrier β (fsIterLe M.carrier book β) (apply book β) ∧
      ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (FSBook.before M hb hbf hβ) K),
        ∃ e ∈ (M.extend _ hK).carrier, IsCopy (M.extend _ hK).carrier
          (fsEvalRel M.carrier (apply book β) (genericSet (FSBook.before M hb hbf hβ) K))
          (aleph1In M.carrier) e)
    (α : ZFSet.{u}) (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (G : Set ZFSet.{u}) (hG : IsGeneric (fsIterPoset M.carrier book hb hbf α hα) G) :
    EventuallySplits (M.extend _ hG).carrier A (aleph1In M.carrier) := by
  refine (fsFrame M.carrier).eventuallySplits (hb := hb) (hbf := hbf) (fsIter_hasCCC M hb hbf) hA h0
    (fun β hβ _ K hK B hB ↦ ?_) hα hG
  obtain ⟨e, he, hc⟩ := (hbook β hβ).2 K hK
  exact hc.robust (subset_genericExtension _ hK.one_mem aleph1In_mem) he nameValue_subset hB

end Hechler

end TopologyByExample.Forcing
