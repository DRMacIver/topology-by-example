/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Trace
public import TopologyByExample.Forcing.CohenSymmetry.FiniteMeet
public import TopologyByExample.Forcing.Model.FunctionValues
public import TopologyByExample.Forcing.PsiCohen.Repeat

/-!
# An omitted row meets the same generic real

If a name for a set of integers has support missing one petal, hits
on a prescribed infinite set of rows can be transferred to that row.

The transferred witness must be compatible both with the original condition
and with the witness that the integer lies in the named set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenSymmetry

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {H F J R S B P A j k n b : ZFSet.{u}}

/-- A witness for membership in the interpretation of a nice name. -/
def Reads (H n b : ZFSet.{u}) : Prop :=
  ∃ A ∈ ran H, ZFSet.pair n A ∈ H ∧ b ∈ A

/-- Read off witnesses from a function into antichains. -/
theorem reads_iff (hf : ZFSet.IsFunc ZFSet.omega A H) (hn : n ∈ ZFSet.omega) :
    Reads H n b ↔ b ∈ apply H n := by
  constructor
  · rintro ⟨A, _, hp, hb⟩
    rwa [apply_eq_of_mem (isFunction_of_isFunc hf) hp]
  have hg := pair_apply_mem_of_isFunc hf hn
  exact fun hb ↦ ⟨_, mem_ran.mpr ⟨n, hg⟩, hg, hb⟩

private theorem reads_def (hh : H ∈ M) : Definable2 M (Reads H) :=
  DefinablePred.bex_const trans (ran_mem hh)
    ((Delta0Pred.pair_mem_const trans nonempty hh 1 0).toDefinable.and
      (DefinablePred.mem nonempty 2 0))

private def Combined (P F H j k r : ZFSet.{u}) : Prop :=
  ∃ n ∈ ZFSet.omega, k ∈ n ∧ (∃ q ∈ P, Hit F j n q ∧ q ⊆ r) ∧
    ∃ b ∈ P, Reads H n b ∧ b ⊆ r

private theorem combined_def (hp : P ∈ M) (hf : F ∈ M) (hh : H ∈ M)
    (hj : j ∈ M) (hk : k ∈ M) : Definable1 M (Combined P F H j k) := by
  have ht := trans (M := M)
  have hsub := (Delta0Pred.subset ht nonempty 0 2).toDefinable
  exact DefinablePred.bex_const ht omega_mem ((DefinablePred.const_mem hk 0).and
    ((DefinablePred.bex_const ht hp
      ((((hit_def hf).spec hj).reindex (fun | 0 => 1 | _ => 0)).and hsub)).and
    (DefinablePred.bex_const ht hp
      (((reads_def hh).reindex (fun | 0 => 1 | _ => 0)).and hsub))))

/-- Transfer an intersection with a generic real on a prescribed infinite
set of rows to any twin whose petal is disjoint from the real's support. -/
theorem Twins.transfer_reads (h : Twins M ZFSet.omega F J R S)
    {G : Set ZFSet.{u}} (hG : IsGeneric (Add M) G)
    (hb : B ∈ M) (hs : B ⊆ J) (hinf : {i | i ∈ B}.Infinite)
    (hh : H ∈ M) (hj : j ∈ J)
    (havoid : ∀ y ∈ support H, y ∈ support (row F ZFSet.omega j) → y ∈ R)
    (hk : k ∈ ZFSet.omega)
    (hrows : ∀ i ∈ B, ∃ n ∈ ZFSet.omega, k ∈ n ∧ (∃ a ∈ G, Hit F i n a) ∧
      ∃ b ∈ G, Reads H n b) :
    ∃ n ∈ ZFSet.omega, k ∈ n ∧ (∃ q ∈ G, Hit F j n q) ∧ ∃ b ∈ G, Reads H n b := by
  have hκ : aleph2In M ∈ M := aleph2In_mem
  have hd := combined_def (Add M).P_mem h.ground hh (trans h.large.mem hj) (trans omega_mem hk)
  obtain ⟨r, hr, n, hn, hkn, ⟨q, hq, hhq, hqr⟩, b, hbp, hread, hbr⟩ :=
    IsGeneric.meets_of_refinements hG hd (by
      intro p hp
      obtain ⟨i, hi, s, hsg, hcp⟩ := h.repeat_bits_in hG hj hp hb hs hinf
      obtain ⟨n, hn, hkn, ⟨a, ha, hh⟩, b, hb, hread⟩ := hrows i hi
      obtain ⟨q, hq, ht⟩ := h.transfer i (hs hi) j hj _ hn a hh
      have hqp := h.condition _ hj _ hn _ hq
      have hback : Copies (fun y x ↦ Link S i j x y) p s := by
        rintro y x ⟨m, hm, hx, hy⟩
        exact hcp y x ⟨m, hm, hy, hx⟩
      have hpq := ht.compat hκ hqp (hG.subset hp) hback (hG.toIsFilter.compat hsg ha)
      have hpb := compatible_union hκ (hG.toIsFilter.compat hp hb)
      have hmerge : (Add M).Compat (p ∪ b) q := by
        apply compatible_of_bits hκ hpb hqp
        intro y m u v hu hv
        rcases ZFSet.mem_union.mp hu with hu | hu
        · exact compatible_bits hκ hpq hu hv
        obtain ⟨A, hA, _, hbA⟩ := hread
        have hy : y ∈ support H := mem_coordinates.mpr
          ⟨b, ZFSet.mem_sUnion.mpr ⟨A, hA, hbA⟩, m, u, hu⟩
        have hyr := havoid y hy (hq.on_support hn hv)
        obtain ⟨x, hxy, hxv⟩ := ht y m v hv
        have he := (h.transport _ (hs hi) _ hj).left hxy (h.fixed _ (hs hi) _ hj _ hyr)
        subst x
        exact compatible_bits hκ (hG.toIsFilter.compat hb ha) hu hxv
      obtain ⟨r, hr, hrpb, hrq⟩ := hmerge
      have hsub := ((cohenPoset_le_iff hκ).mp hrpb).2.2
      exact ⟨r, hr, (cohenPoset_le_iff hκ).mpr ⟨hr, hG.subset hp,
        fun _ hz ↦ hsub (ZFSet.mem_union.mpr (.inl hz))⟩,
        n, hn, hkn, ⟨q, hqp, hq, ((cohenPoset_le_iff hκ).mp hrq).2.2⟩,
        b, hG.subset hb, hread, fun _ hz ↦ hsub (ZFSet.mem_union.mpr (.inr hz))⟩)
  exact ⟨n, hn, hkn, ⟨q, hG.upward hr hq
    ((cohenPoset_le_iff hκ).mpr ⟨hG.subset hr, hq, hqr⟩), hhq⟩,
    b, hG.upward hr hbp ((cohenPoset_le_iff hκ).mpr ⟨hG.subset hr, hbp, hbr⟩), hread⟩

end TopologyByExample.Forcing.CohenSymmetry
