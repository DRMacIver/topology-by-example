/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MillerModels.GroupingIterands
public import TopologyByExample.Forcing.FiniteNorm.Real

/-!
# The poset of good families is grouping

A condition of the forcing with good families consists of a good set `Z` of finite sets and a set of
nodes. Since `Z` is good, there is a function `f` such that each interval `[n, f n)` contains the
members of a finite subfamily of `Z` of norm `n`. If a set `a` contains infinitely many of these
intervals, then the members of `Z` inside `a` form a good set, and together with the nodes whose new
elements belong to `a` they form a condition. It forces that the generic set is almost contained in
`a`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel MillerGrouping

namespace FiniteNorm

open FilterMiller hiding Good par par_mem CondOn OrderOn condOn_iff orderOn_iff condOn_pure
  orderOn_pure IsStep stepGraph mem_stepGraph cond_top realP_top le_top definable_order mem_P_iff
  cd_mem_P realP_of_mem exists_cond le_iff env env_mem

variable {V : Set ZFSet.{u}} [TransitiveModel V] {p : Pre} {o : Finset ℕ}

/-- The interval `[n, v)` contains the members of a finite subfamily of `Z` of norm `n`. -/
private def HasFamily (Z : Set (Finset ℕ)) (n v : ℕ) : Prop :=
  ∃ b, ∃ F : Finset ℕ, n ≤ b ∧ Nor n b (fam F) ∧
    ∀ c ∈ F, fs c ∈ Z ∧ (fs c).Nonempty ∧ ∀ x ∈ fs c, b ≤ x ∧ x < v

omit [TransitiveModel V] in
private theorem exists_hasFamily {Z : Set (Finset ℕ)} (hZ : Good Z) (n : ℕ) :
    ∃ v, HasFamily Z n v := by
  obtain ⟨b, hb, F, h, hn⟩ := good_iff.mp hZ n n
  obtain ⟨v, hv⟩ := exists_bound (F.biUnion fs)
  exact ⟨v, b, F, hb, hn, fun c hc ↦ ⟨(h c hc).1, (h c hc).2.1, fun x hx ↦
    ⟨(h c hc).2.2 x hx, hv x (Finset.mem_biUnion.mpr ⟨c, hc, hx⟩)⟩⟩⟩

/-- Some member of a family with late intervals contains the members of a good set in infinitely
many windows, so its part of the good set is good. -/
private theorem exists_good_inside (hp : RealP V p) (hZ : Good p.Z) {E : ZFSet.{u}}
    (h : ∀ f ∈ omegaFunsIn V, ∃ a ∈ E, Intervals f a) :
    ∃ a ∈ E, Good {z ∈ p.Z | ∀ x ∈ z, x ∈ rd ℕ a} := by
  have := hp.Z
  have hd : Definable2 V (fun x y ↦ HasFamily p.Z (de ℕ x) (de ℕ y)) := by
    have h : DefinablePred V (fun ρ ↦ HasFamily p.Z (de ℕ (ρ 0)) (de ℕ (ρ 1))) := by
      unfold HasFamily
      rdef [Term.nor]
    exact h
  obtain ⟨f, hf, hff, hsel⟩ := exists_selector_of_definable omega_mem omega_mem hd fun n _ ↦ by
    obtain ⟨v, hv⟩ := exists_hasFamily hZ (de ℕ n)
    exact ⟨en v, en_mem_omega v, by simpa using hv⟩
  obtain ⟨a, ha, hi⟩ := h f (mem_omegaFunsIn.mpr ⟨hf, hff⟩)
  refine ⟨a, ha, good_iff.mpr fun k m ↦ ?_⟩
  obtain ⟨n, hn, hkn, hint⟩ := hi _ (zfNat_mem_omega (max k m))
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  have hkn := zfNat_subset_iff.mp hkn
  have hw := hsel _ hn
  obtain ⟨v, hv⟩ := mem_omega_iff.mp (apply_mem_codomain hff hn)
  have hde (n : ℕ) : de ℕ (zfNat.{u} n) = n := de_en (α := ℕ) n
  rw [hv, hde, hde] at hw
  obtain ⟨b, F, hb, hF, hn⟩ := hw
  refine ⟨b, by omega, F, fun c hc ↦ ?_, hF.anti (by omega)⟩
  obtain ⟨h1, h2, h3⟩ := hn c hc
  refine ⟨⟨h1, fun x hx ↦ ?_⟩, h2, fun x hx ↦ (h3 x hx).1⟩
  exact hint _ (zfNat_mem_omega x) (zfNat_subset_iff.mpr (hb.trans (h3 x hx).1))
    (hv ▸ zfNat_subset_iff.mpr (h3 x hx).2.le)

/-- A condition of the generic filter has its nodes, beyond the stem, inside a member of the
family. -/
private theorem exists_inside_generic {G : Set ZFSet.{u}} (hG : IsGeneric (fkPoset V) G)
    {E : ZFSet.{u}} (hE : E ∈ V)
    (h : ∀ f ∈ omegaFunsIn V, ∃ a ∈ E, Intervals f a) :
    ∃ a ∈ E, ∃ p o, cd p ∈ G ∧ FCond p o ∧ ∀ s ∈ p.S, ∀ i ∈ s, i ∉ o → i ∈ rd ℕ a := by
  let Q (p : Pre) (A : Set ℕ) : Prop := ∃ o, FCond p o ∧ ∀ s ∈ p.S, ∀ i ∈ s, i ∉ o → i ∈ A
  have hQ : DefinablePred V (fun ρ ↦ Q (dp (ρ 1)) (rd ℕ (ρ 0))) := by
    unfold Q
    pdef [PTerm.fcond]
  obtain ⟨x, hx, ⟨a, ha, h⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun x ↦ ∃ a ∈ E, Q (dp x) (rd ℕ a)) (DefinablePred.bex_const trans hE hQ)
    fun x hx _ ↦ by
      obtain ⟨p, o, hp, hpo, rfl⟩ := mem_P_iff.mp hx
      obtain ⟨a, ha, hb⟩ := exists_good_inside hp hpo.good h
      have hB : Real V (rd ℕ a) := real_rd (trans hE ha)
      let q : Pre := ⟨{z ∈ p.Z | ∀ x ∈ z, x ∈ rd ℕ a}, {s ∈ p.S | ∀ i ∈ s, i ∉ o → i ∈ rd ℕ a}⟩
      have hq : RealP V q := by
        refine PTerm.real (P := fun _ ↦ q) (ρ := fun _ ↦ ∅) ?_ fun _ ↦ empty_mem _
        have := hp.S
        have := hp.Z
        unfold q
        pdef
      have hqo : FCond q o := by
        refine ⟨hb, ⟨hpo.stem, fun _ h h' ↦ (h' h).elim⟩, fun s hs ↦ hpo.ext s hs.1,
          fun s hs ↦ (hpo.step s hs.1).imp fun b hb z hz hge ↦ ?_⟩
        obtain ⟨x, hx, h0, hsx, hS⟩ := hb z hz.1 hge
        refine ⟨x, hx, h0, hsx, hS, fun a ha hao ↦ ?_⟩
        exact (Finset.mem_union.mp ha).elim (hs.2 a · hao) fun h ↦ hz.2 a (hx h)
      exact ⟨_, cd_mem_P hq hqo, cd_le hq hp hqo hpo
        ⟨⟨0, fun z hz _ ↦ ⟨z, hz.1, subset_rfl⟩⟩, fun _ h ↦ h.1⟩, a, ha, by
          rw [dp_cd]; exact ⟨o, hqo, fun s hs ↦ hs.2⟩⟩
  obtain ⟨p, _, _, _, rfl⟩ := mem_P_iff.mp (hG.subset hx)
  rw [dp_cd] at h
  obtain ⟨o, hpo, h⟩ := h
  exact ⟨a, ha, p, o, hx, hpo, h⟩

end FiniteNorm

open FiniteNorm FilterMiller

/-- The forcing with good families is grouping. -/
theorem addsGrouping_fkPoset (N : CTM.{u}) : AddsGrouping N (fkPoset N.carrier) := by
  intro H hH
  refine ⟨st (FiniteNorm.realSet H), FiniteNorm.realSet_mem hH,
    ⟨st_subset _, fun m hm ↦ ?_⟩, fun E hE _ h ↦ ?_⟩
  · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨a, ha, hma⟩ := FiniteNorm.realSet_infinite hH m
    exact ⟨zfNat a, mem_st.mpr ⟨a, ha, rfl⟩, zfNat_mem_iff.mpr hma⟩
  · obtain ⟨a, ha, p, o, hp, hpo, hs⟩ := FiniteNorm.exists_inside_generic hH hE h
    obtain ⟨m, hm⟩ := exists_bound o
    refine ⟨a, ha, _, zfNat_mem_omega m, fun x hx hmx ↦ ?_⟩
    obtain ⟨i, hi, rfl⟩ := mem_st.mp hx
    obtain ⟨s, hsS, his⟩ := FiniteNorm.realSet_sub hH hp hi
    exact hs s hsS i his fun hio ↦ absurd (hm i hio) (zfNat_mem_iff.mp hmx).le.not_gt

end TopologyByExample.Forcing
