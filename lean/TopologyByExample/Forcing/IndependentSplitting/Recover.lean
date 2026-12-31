/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.IndependentSplitting.Generated
public import TopologyByExample.Forcing.IndependentSplitting.Ultrafilter

/-!
# Recovering the branch from a sequence of traces

A sequence of generated traces along a branch may miss every column on
a filter-large set of indices. In that case the branch and the sequence
are both determined by their restrictions up to a bound on the seeds.
Consequently an extension adding no reals adds no such examples if the
node data and the filter base are old.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.IndependentSplitting

open Forcing Forcing.TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N]
  {e g U O s h V θ b j n : ZFSet.{u}}

/-- At and above the bound, each row has a predecessor and its first
predecessor in the local numbering determines the bit. -/
private def First (e V b j n : ZFSet.{u}) : Prop :=
  (∃ x ∈ b, ZFSet.pair j x ∈ V ∧ ZFSet.pair (ZFSet.pair b x) n ∈ e) ∧
    ∀ y ∈ b, ZFSet.pair j y ∈ V → ∀ m ∈ n, ZFSet.pair (ZFSet.pair b y) m ∉ e

private theorem First.congr {W : ZFSet.{u}} (hf : First e V b j n)
    (h : ∀ y ∈ b, ZFSet.pair j y ∈ V ↔ ZFSet.pair j y ∈ W) : First e W b j n := by
  obtain ⟨x, hx, hxV, hxe⟩ := hf.1
  exact ⟨⟨x, hx, (h x hx).mp hxV, hxe⟩, fun y hy hyW ↦ hf.2 y hy ((h y hy).mpr hyW)⟩

private theorem First.unique {m : ZFSet.{u}} (hf : First e V b j n) (hf' : First e V b j m)
    (hn : n ∈ ZFSet.omega.{u}) (hm : m ∈ ZFSet.omega.{u}) : n = m := by
  rcases (isOrdinal_omega.mem hn).mem_trichotomous (isOrdinal_omega.mem hm) with h | h | h
  · obtain ⟨x, hx, hxV, hxe⟩ := hf.1
    exact (hf'.2 x hx hxV n h hxe).elim
  · exact h
  obtain ⟨x, hx, hxV, hxe⟩ := hf'.1
  exact (hf.2 x hx hxV m h hxe).elim

private theorem exists_first (hi : IsIndexing O e) (hb : b ∈ O)
    {d : ZFSet.{u}} (hd : d ∈ b) (hdO : d ∈ O)
    (ht : GeneratedTrace O e h d {x | ZFSet.pair j x ∈ V}) :
    ∃ n ∈ ZFSet.omega.{u}, First e V b j n ∧
      (ZFSet.pair j b ∈ V ↔ ZFSet.pair b n ∈ h) := by
  classical
  have hex : ∃ k, ∃ x ∈ b, ZFSet.pair j x ∈ V ∧ idx e b x = k :=
    ⟨_, d, hd, ht.self hdO, rfl⟩
  obtain ⟨x, hx, hxV, he⟩ := Nat.find_spec hex
  have hm (y) (hy : y ∈ b) (hyV : ZFSet.pair j y ∈ V) :
      idx e b x ≤ idx e b y := he.symm ▸ Nat.find_min' hex ⟨y, hy, hyV, rfl⟩
  refine ⟨_, zfNat_mem_omega (idx e b x), ⟨⟨x, hx, hxV, (hi.pair_mem_iff hb hx).mpr rfl⟩,
    fun y hy hyV m hm' hme ↦ ?_⟩, ?_⟩
  · obtain ⟨m, rfl⟩ := mem_omega_iff.mp
      (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hm')
    exact (hm y hy hyV).not_gt ((hi.pair_mem_iff hb hy).mp hme ▸ zfNat_mem_iff.mp hm')
  change b ∈ {x | ZFSet.pair j x ∈ V} ↔ _
  rw [ht b, and_iff_right hb, or_iff_right (show d ≠ b from fun h ↦ ZFSet.mem_irrefl _ (h ▸ hd))]
  refine ⟨fun ⟨y, hyV, hy, hyb, hymin⟩ ↦ ?_, fun h ↦
    ⟨x, hxV, hx, h, fun y hyV hy ↦ hm y hy hyV⟩⟩
  rwa [le_antisymm (hm y hy hyV) (hymin x hxV hx)]

private def Approx (N : Set ZFSet.{u}) (e g U θ t W a s V : ZFSet.{u}) : Prop :=
  ∀ b ∈ a, (b ∈ θ → (b ∈ s ↔ b ∈ t) ∧
      ∀ j ∈ ZFSet.omega.{u}, ZFSet.pair j b ∈ V ↔ ZFSet.pair j b ∈ W) ∧
    (b ∉ θ → (∃ D ∈ U, ∀ j ∈ D, ZFSet.pair j b ∉ V) ∧ ∃ x ∈ N,
      (∀ η ∈ x, η ∈ s ∧ η ∈ b) ∧ (∀ η ∈ b, η ∈ s → η ∈ x) ∧
      ∀ j ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u}, First e V b j n →
        (ZFSet.pair j b ∈ V ↔
          ¬(ZFSet.pair (ZFSet.pair b (ZFSet.pair x ∅)) n ∈ g ↔ b ∈ s)))

/-- A sequence avoiding each column on a filter-large set and its branch are old
if all their countable restrictions are old. -/
theorem mem_of_generated_misses (hi : IsIndexing (aleph1In N) e)
    (he : e ∈ N) (hg : g ∈ N) (hU : U ∈ N) (hu : IsUltraBase N U)
    (hs : s ⊆ aleph1In N) (hbr : IsBranchSet (aleph1In N) g s ∅ h)
    (hθ : θ ∈ aleph1In N) (hV : V ⊆ ZFSet.prod ZFSet.omega (aleph1In N))
    (hgen : ∀ j ∈ ZFSet.omega.{u}, ∃ d ∈ θ, GeneratedTrace (aleph1In N) e h d
      {x | ZFSet.pair j x ∈ V})
    (hmiss : ∀ b ∈ aleph1In N, ∃ D ∈ U, ∀ j ∈ D, ZFSet.pair j b ∉ V)
    (happ : ∀ a ∈ aleph1In N, s ∩ a ∈ N ∧ V ∩ ZFSet.prod ZFSet.omega a ∈ N) :
    s ∈ N ∧ V ∈ N := by
  have hO := aleph1In_mem (M := N)
  have hw := omega_mem (M := N)
  have h0 := empty_mem N
  have hθN := trans hO hθ
  let t := s ∩ θ
  let W := V ∩ ZFSet.prod ZFSet.omega θ
  obtain ⟨ht, hW⟩ : t ∈ N ∧ W ∈ N := happ _ hθ
  have first (b) (hb : b ∈ aleph1In N) (hn : b ∉ θ) (j) (hj : j ∈ ZFSet.omega.{u}) :
      ∃ n ∈ ZFSet.omega.{u}, First e V b j n ∧
        (ZFSet.pair j b ∈ V ↔
          ¬(ZFSet.pair (ZFSet.pair b (ZFSet.pair (s ∩ b) ∅)) n ∈ g ↔ b ∈ s)) := by
    obtain ⟨d, hd, hdg⟩ := hgen j hj
    have hdb : d ∈ b := by
      rcases (isOrdinal_aleph1In.mem hθ).mem_trichotomous (isOrdinal_aleph1In.mem hb) with
        h | rfl | h
      · exact (isOrdinal_aleph1In.mem hb).isTransitive _ h hd
      · exact hd
      exact (hn h).elim
    obtain ⟨n, hno, hf, hm⟩ := exists_first hi hb hdb (mem_aleph1_trans hd hθ) hdg
    have hem : (∅ : ZFSet.{u}) ∩ b = ∅ := ZFSet.ext fun y ↦
      ⟨fun h ↦ (ZFSet.mem_inter.mp h).1, fun h ↦ (ZFSet.notMem_empty _ h).elim⟩
    exact ⟨n, hno, hf, hm.trans (by rw [hbr b hb n hno, hem])⟩
  have good (a) (ha : a ∈ aleph1In N) :
      Approx N e g U θ t W a (s ∩ a) (V ∩ ZFSet.prod ZFSet.omega a) := by
    intro b hb
    have hbO := mem_aleph1_trans hb ha
    have hsub := (isOrdinal_aleph1In.mem ha).isTransitive _ hb
    have hmem {x} (hx : x ∈ a) {j} (hj : j ∈ ZFSet.omega.{u}) :
        ZFSet.pair j x ∈ V ∩ ZFSet.prod ZFSet.omega a ↔ ZFSet.pair j x ∈ V :=
      ZFSet.mem_inter.trans (and_iff_left (ZFSet.pair_mem_prod.mpr ⟨hj, hx⟩))
    refine ⟨fun h ↦ ⟨?_, fun j hj ↦ ?_⟩, fun hn ↦ ?_⟩
    · simp only [ZFSet.mem_inter, hb, t, h, and_true]
    · exact (hmem hb hj).trans (ZFSet.mem_inter.trans
        (and_iff_left (ZFSet.pair_mem_prod.mpr ⟨hj, h⟩))).symm
    obtain ⟨D, hD, hno⟩ := hmiss b hbO
    refine ⟨⟨D, hD, fun j hj h ↦ hno j hj (ZFSet.mem_inter.mp h).1⟩,
      s ∩ b, (happ b hbO).1, fun η hη ↦ ?_, fun η hη hηs ↦ ?_, fun j hj n hno hf ↦ ?_⟩
    · obtain ⟨h₁, h₂⟩ := ZFSet.mem_inter.mp hη
      exact ⟨ZFSet.mem_inter.mpr ⟨h₁, hsub h₂⟩, h₂⟩
    · exact ZFSet.mem_inter.mpr ⟨(ZFSet.mem_inter.mp hηs).1, hη⟩
    obtain ⟨m, hm, hf', hbit⟩ := first b hbO hn j hj
    obtain rfl := (hf.congr fun _ h ↦ hmem (hsub h) hj).unique hf' hno hm
    exact (hmem hb hj).trans (hbit.trans (not_congr (iff_congr Iff.rfl
      (ZFSet.mem_inter.trans (and_iff_left hb)).symm)))
  have unique {a r Y} (ha : a ∈ aleph1In N) (h : Approx N e g U θ t W a r Y) :
      ∀ b ∈ a, (b ∈ r ↔ b ∈ s) ∧ ∀ j ∈ ZFSet.omega.{u},
        ZFSet.pair j b ∈ Y ↔ ZFSet.pair j b ∈ V := by
    intro b
    induction b using ZFSet.inductionOn with
    | h b ih =>
    intro hb
    have hbO := mem_aleph1_trans hb ha
    have hsub := (isOrdinal_aleph1In.mem ha).isTransitive _ hb
    by_cases hn : b ∈ θ
    · obtain ⟨hs, hv⟩ := (h b hb).1 hn
      exact ⟨hs.trans (ZFSet.mem_inter.trans (and_iff_left hn)), fun j hj ↦
        (hv j hj).trans (ZFSet.mem_inter.trans
          (and_iff_left (ZFSet.pair_mem_prod.mpr ⟨hj, hn⟩)))⟩
    obtain ⟨⟨D, hD, hDY⟩, x, -, hx, hx', hy⟩ := (h b hb).2 hn
    have hxs : x = s ∩ b := ZFSet.ext fun η ↦ by
      have he (hη : η ∈ b) := (ih η hη (hsub hη)).1
      rw [ZFSet.mem_inter]
      exact ⟨fun h ↦ ⟨(he (hx η h).2).mp (hx η h).1, (hx η h).2⟩,
        fun h ↦ hx' η h.2 ((he h.2).mpr h.1)⟩
    rw [hxs] at hy
    have eqn (j) (hj : j ∈ ZFSet.omega.{u}) :
        (ZFSet.pair j b ∈ Y ↔ ZFSet.pair j b ∈ V) ↔ (b ∈ r ↔ b ∈ s) := by
      obtain ⟨n, hn, hf, hbit⟩ := first b hbO hn j hj
      rw [hy j hj n hn (hf.congr fun η hη ↦ (ih η hη (hsub hη)).2 j hj |>.symm), hbit]
      tauto
    obtain ⟨D', hD', hDV⟩ := hmiss b hbO
    obtain ⟨E, hE, h₁, h₂⟩ := hu.directed D hD D' hD'
    obtain ⟨j, hj, -⟩ := (hu.infinite E hE).2 _ (zfNat_mem_omega 0)
    have hbs := (eqn j ((hu.infinite E hE).1 hj)).mp
      (iff_of_false (hDY j (h₁ hj)) (hDV j (h₂ hj)))
    exact ⟨hbs, fun j hj ↦ (eqn j hj).mpr hbs⟩
  have hdef : Definable3 N (Approx N e g U θ t W) := by
    unfold Approx First
    tvdef
  have hs' : s = ZFSet.sep (fun b ↦ ∃ a ∈ aleph1In N, b ∈ a ∧
      ∃ r ∈ N, ∃ Y ∈ N, Approx N e g U θ t W a r Y ∧ b ∈ r) (aleph1In N) := by
    ext b
    rw [ZFSet.mem_sep]
    refine ⟨fun h ↦ ?_, fun ⟨_, a, ha, hb, r, _, Y, _, h, hr⟩ ↦
      (unique ha h b hb).1.mp hr⟩
    have hb := hs h
    obtain ⟨hr, hY⟩ := happ _ (succ_mem_aleph1 hb)
    exact ⟨hb, _, succ_mem_aleph1 hb, ZFSet.mem_insert _ _, _, hr, _, hY,
      good _ (succ_mem_aleph1 hb), ZFSet.mem_inter.mpr ⟨h, ZFSet.mem_insert _ _⟩⟩
  have hV' : V = ZFSet.pairSep (fun j b ↦ ∃ a ∈ aleph1In N, b ∈ a ∧
      ∃ r ∈ N, ∃ Y ∈ N, Approx N e g U θ t W a r Y ∧ ZFSet.pair j b ∈ Y)
      ZFSet.omega (aleph1In N) := by
    ext z
    constructor
    · intro h
      obtain ⟨j, hj, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hV h)
      obtain ⟨hr, hY⟩ := happ _ (succ_mem_aleph1 hb)
      exact pair_mem_pairSep.mpr ⟨hj, hb, _, succ_mem_aleph1 hb, ZFSet.mem_insert _ _, _,
        hr, _, hY, good _ (succ_mem_aleph1 hb), ZFSet.mem_inter.mpr
          ⟨h, ZFSet.pair_mem_prod.mpr ⟨hj, ZFSet.mem_insert _ _⟩⟩⟩
    intro h
    obtain ⟨j, hj, b, -, rfl, a, ha, hb, r, -, Y, -, h, hy⟩ := ZFSet.mem_pairSep.mp h
    exact ((unique ha h b hb).2 j hj).mp hy
  rw [hs', hV']
  exact ⟨sep_mem_of_definable (by tvdef [hdef]) hO, pairSep_mem (by tvdef [hdef]) hw hO⟩

end TopologyByExample.IndependentSplitting
