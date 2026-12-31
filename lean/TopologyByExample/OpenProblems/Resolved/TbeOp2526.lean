/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
public import TopologyByExample.Forcing.Certificates.Basic
import TopologyByExample.Forcing.RestrictedMartin.PowerExtension
import TopologyByExample.Forcing.RestrictedMartin.CoverValues
import TopologyByExample.Forcing.Universe.QSet
import TopologyByExample.Forcing.Universe.Rows
import TopologyByExample.Forcing.MartinAxiom.AlephOneModel
import TopologyByExample.Forcing.MartinAxiom.MathiasPrikry
import TopologyByExample.Forcing.Principles.Sentences
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Axioms.Independence.CardinalCharacteristics

/-!
# TBE-OP-2526. Simultaneous finite sums beyond the pseudointersection number

Use the extension in `RestrictedMartin.PowerExtension` over a model of Martin's axiom.
The extension has more than continuum many subsets of the first uncountable ordinal
and the same reals. An idempotent ultrafilter from the smaller model still decides
every colour class. Every subfamily of size at most ℵ₁ has a pseudointersection,
since such a family is covered by a small subfamily of the old model. Thin the
pseudointersection using the bounding number to obtain simultaneous finite sums.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.TbeOp2526

open Forcing Forcing.TransitiveModel

private abbrev Z := ZFSet.{0}
private abbrev W : Z := ZFSet.omega

private noncomputable def op (f x y : Z) : Z := apply f (ZFSet.pair x y)

private def Law (f : Z) : Prop :=
  (∀ x ∈ W, ∀ y ∈ W, op f x y ∈ W ∧ x ⊆ op f x y) ∧
    ∀ x ∈ W, ∀ y ∈ W, ∀ z ∈ W, op f (op f x y) z = op f x (op f y z)

private def Stable (f F : Z) : Prop :=
  ∀ A ∈ F, ∃ B ∈ F, ∀ x ∈ B, ∃ C ∈ F, ∀ y ∈ C, op f x y ∈ A

private def Base (F : Z) : Prop :=
  (∀ A ∈ F, IsInfiniteSubOmega A) ∧
  (∀ k ∈ W, ∃ A ∈ F, ∀ x ∈ A, k ∈ x) ∧
  ∀ A ∈ F, ∀ B ∈ F, ∃ C ∈ F, C ⊆ A ∧ C ⊆ B

private def Decides (P F : Z) : Prop :=
  ∀ A ∈ P, ∃ B ∈ F, B ⊆ A ∨ ∀ x ∈ B, x ∉ A

private def Principle (M : Set Z) [TransitiveModel M] : Prop :=
  ∀ f ∈ M, f ⊆ ZFSet.prod (ZFSet.prod W W) W → Law f →
    ∃ F ∈ M, Base F ∧ Stable f F ∧ Decides (powersetIn M W) F ∧
      ∀ D ∈ M, D ⊆ F → HasInjectionIn M D (aleph1In M) →
        ∃ X ∈ M, IsInfiniteSubOmega X ∧ ∀ A ∈ D, Forcing.AlmostSubset X A

set_option maxHeartbeats 2000000 in
-- Expanding the quantifiers in the first-order translation is expensive.
private theorem expressible : HasSentence Principle :=
  HasSentence.of_uniform (by
    unfold Principle Law Base Stable Decides op W
    uform_auto)

variable {M : Set Z} [TransitiveModel M] {f F U : Z}

/-- The union of a maximal chain is a maximal base. Use the extra stability condition
for the first maximization and omit it when extending the base to an ultrafilter. -/
private theorem maximal (p : Prop) (hf : f ∈ M) (hF : F ∈ M)
    (hb : Base F) (ht : p → Stable f F) :
    ∃ U ∈ M, F ⊆ U ∧ Base U ∧ (p → Stable f U) ∧
      ∀ V ∈ M, U ⊆ V → Base V → (p → Stable f V) → V ⊆ U := by
  have hw := omega_mem (M := M)
  have hp := powersetIn_mem hw
  let S := ZFSet.sep (fun A ↦ Base A ∧ (p → Stable f A)) (powersetIn M (powersetIn M W))
  have hs : S ∈ M := by
    refine sep_mem_of_definable ?_ (powersetIn_mem hp)
    by_cases h : p
    · simp only [h, true_implies, Base, IsInfiniteSubOmega, Stable, op]
      zfdef
    · simp only [h, false_implies, and_true, Base, IsInfiniteSubOmega]
      zfdef
  have mem {A : Z} (ha : A ∈ M) (h : Base A) (h' : p → Stable f A) : A ∈ S :=
    ZFSet.mem_sep.mpr ⟨(mem_powersetIn hp).mpr ⟨ha, fun _ he ↦
      (mem_powersetIn hw).mpr ⟨trans ha he, (h.1 _ he).1⟩⟩, h, h'⟩
  obtain ⟨C, hc, hi, hs', hchain, hm⟩ := exists_maximal_pairwise hs (singleton_mem hF)
    (R := fun A B ↦ A ⊆ B ∨ B ⊆ A) (by zfdef) (fun _ _ h ↦ h.symm)
    (fun _ h ↦ (ZFSet.mem_singleton.mp h).symm ▸ mem hF hb ht)
    (fun _ h _ h' hn ↦
      (hn ((ZFSet.mem_singleton.mp h).trans (ZFSet.mem_singleton.mp h').symm)).elim)
  have hfc : F ∈ C := hi (ZFSet.mem_singleton.mpr rfl)
  have good {A : Z} (h : A ∈ C) := (ZFSet.mem_sep.mp (hs' h)).2
  let V := ZFSet.sUnion C
  have sub {A : Z} (h : A ∈ C) : A ⊆ V := fun _ he ↦ ZFSet.mem_sUnion.mpr ⟨_, h, he⟩
  refine ⟨V, sUnion_mem hc, sub hfc, ⟨?_, ?_, ?_⟩, ?_, ?_⟩
  · intro A ha
    obtain ⟨B, hb, ha⟩ := ZFSet.mem_sUnion.mp ha
    exact (good hb).1.1 _ ha
  · intro k hk
    obtain ⟨A, ha, h⟩ := hb.2.1 k hk
    exact ⟨_, sub hfc ha, h⟩
  · intro A ha B hb
    obtain ⟨X, hx, ha⟩ := ZFSet.mem_sUnion.mp ha
    obtain ⟨Y, hy, hb⟩ := ZFSet.mem_sUnion.mp hb
    have : X ⊆ Y ∨ Y ⊆ X := by
      by_cases h : X = Y
      · exact .inl h.subset
      exact hchain X hx Y hy h
    rcases this with h | h
    · obtain ⟨D, hd, hh⟩ := (good hy).1.2.2 _ (h ha) _ hb
      exact ⟨D, sub hy hd, hh⟩
    obtain ⟨D, hd, hh⟩ := (good hx).1.2.2 _ ha _ (h hb)
    exact ⟨D, sub hx hd, hh⟩
  · intro h A ha
    obtain ⟨X, hx, ha⟩ := ZFSet.mem_sUnion.mp ha
    obtain ⟨B, hb, hs⟩ := (good hx).2 h A ha
    refine ⟨_, sub hx hb, fun x he ↦ ?_⟩
    obtain ⟨D, hd, hh⟩ := hs x he
    exact ⟨D, sub hx hd, hh⟩
  · intro A ha he h h'
    exact sub ((hm A (mem ha h h')).resolve_right fun ⟨B, hB, hn⟩ ↦
      hn (.inr fun _ hb ↦ he (sub hB hb)))

private theorem cofinal {A : Z} (h : Base F) (ha : A ∈ F) :
    ∀ k ∈ W, ∃ x ∈ A, k ∈ x := (h.1 _ ha).2

private theorem member {A : Z} (hm : F ∈ M) (h : Base F) (ha : A ∈ F) :
    A ∈ powersetIn M W := (mem_powersetIn omega_mem).mpr ⟨trans hm ha, (h.1 _ ha).1⟩

private theorem infinite_of_meets {A : Z} (h : Base F) (ha : A ⊆ W)
    (h' : ∀ B ∈ F, ∃ x ∈ B, x ∈ A) : IsInfiniteSubOmega A := by
  refine ⟨ha, fun k hk ↦ ?_⟩
  obtain ⟨B, hb, ht⟩ := h.2.1 k hk
  obtain ⟨x, hx, hxa⟩ := h' B hb
  exact ⟨x, hxa, ht x hx⟩

private theorem extension (hf : f ∈ M) (hF : F ∈ M) (hb : Base F) :
    ∃ U ∈ M, F ⊆ U ∧ Base U ∧ Decides (powersetIn M W) U := by
  obtain ⟨U, hu, hs, h, -, hmax⟩ := maximal False hf hF hb False.elim
  refine ⟨U, hu, hs, h, fun A ha ↦ ?_⟩
  obtain ⟨ham, has⟩ := (mem_powersetIn omega_mem).mp ha
  by_cases hd : ∃ B ∈ U, ∀ x ∈ B, x ∉ A
  · obtain ⟨B, hb, hh⟩ := hd
    exact ⟨B, hb, .inr hh⟩
  push Not at hd
  let V := ZFSet.sep (fun D ↦ ∃ B ∈ U, ∀ x ∈ B, x ∈ A → x ∈ D) (powersetIn M W)
  have hv : V ∈ M := sep_mem_of_definable (by zfdef) (powersetIn_mem omega_mem)
  have huv : U ⊆ V := fun B hb ↦
    ZFSet.mem_sep.mpr ⟨member hu h hb, B, hb, fun _ hx _ ↦ hx⟩
  have hbase : Base V := by
    refine ⟨fun D hd' ↦ ?_, fun k hk ↦ ?_, fun D hD E hE ↦ ?_⟩
    · obtain ⟨hm, B, hb, hh⟩ := ZFSet.mem_sep.mp hd'
      apply infinite_of_meets h ((mem_powersetIn omega_mem).mp hm).2
      intro C hc
      obtain ⟨L, hl, hlb, hlc⟩ := h.2.2 _ hb _ hc
      obtain ⟨x, hx, hx'⟩ := hd L hl
      exact ⟨x, hlc hx, hh x (hlb hx) hx'⟩
    · obtain ⟨B, hb, hh⟩ := h.2.1 _ hk
      exact ⟨_, huv hb, hh⟩
    obtain ⟨hm, B, hb, hh⟩ := ZFSet.mem_sep.mp hD
    obtain ⟨-, C, hc, hh'⟩ := ZFSet.mem_sep.mp hE
    obtain ⟨L, hl, hlb, hlc⟩ := h.2.2 _ hb _ hc
    exact ⟨D ∩ E, ZFSet.mem_sep.mpr ⟨(mem_powersetIn omega_mem).mpr
      ⟨inter_mem (trans hv hD) (trans hv hE), fun _ hx ↦
        ((mem_powersetIn omega_mem).mp hm).2 (ZFSet.mem_inter.mp hx).1⟩,
      L, hl, fun x hx ha ↦ ZFSet.mem_inter.mpr ⟨hh x (hlb hx) ha, hh' x (hlc hx) ha⟩⟩,
      fun _ hx ↦ (ZFSet.mem_inter.mp hx).1, fun _ hx ↦ (ZFSet.mem_inter.mp hx).2⟩
  obtain ⟨B, hb, -⟩ := h.2.1 _ ZFSet.omega_zero
  exact ⟨A, hmax _ hv huv hbase False.elim
    (ZFSet.mem_sep.mpr ⟨ha, B, hb, fun _ _ hx ↦ hx⟩), .inl fun _ h ↦ h⟩

private theorem initial (hl : Law f) (M : Set Z) [TransitiveModel M] :
    ∃ F ∈ M, Base F ∧ Stable f F := by
  have hw := omega_mem (M := M)
  let F := ZFSet.sep (fun A ↦ ∃ k ∈ W, ∀ x ∈ W, k ∈ x → x ∈ A) (powersetIn M W)
  have hf : F ∈ M := sep_mem_of_definable (by zfdef) (powersetIn_mem hw)
  have tail (k) (hk : k ∈ W) : ∃ A ∈ F, ∀ x ∈ A, k ∈ x := by
    have hm := trans hw hk
    exact ⟨ZFSet.sep (fun x ↦ k ∈ x) W, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hw).mpr
      ⟨sep_mem_of_definable (by zfdef) hw, ZFSet.sep_subset⟩, k, hk,
      fun _ hx hh ↦ ZFSet.mem_sep.mpr ⟨hx, hh⟩⟩, fun _ hx ↦ (ZFSet.mem_sep.mp hx).2⟩
  have sub {A x : Z} (ha : A ∈ F) (hx : x ∈ A) :=
    ((mem_powersetIn hw).mp (ZFSet.mem_sep.mp ha).1).2 hx
  have upper {k l : Z} (hk : k ∈ W) (hl : l ∈ W) : ∃ m ∈ W, k ∈ m ∧ l ∈ m := by
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hl
    exact ⟨_, zfNat_mem_omega (i + j + 1), zfNat_mem_iff.mpr (by lia), zfNat_mem_iff.mpr (by lia)⟩
  refine ⟨F, hf, ⟨fun A ha ↦ ?_, tail, fun A ha B hb ↦ ?_⟩, fun A ha ↦ ?_⟩
  · obtain ⟨-, k, hk, h⟩ := ZFSet.mem_sep.mp ha
    refine ⟨fun _ hx ↦ sub ha hx, fun l hl ↦ ?_⟩
    obtain ⟨m, hm, hkm, hlm⟩ := upper hk hl
    exact ⟨m, h m hm hkm, hlm⟩
  · obtain ⟨-, k, hk, h⟩ := ZFSet.mem_sep.mp ha
    obtain ⟨-, l, hl, h'⟩ := ZFSet.mem_sep.mp hb
    obtain ⟨m, hm, hkm, hlm⟩ := upper hk hl
    obtain ⟨C, hc, ht⟩ := tail _ hm
    exact ⟨C, hc, fun x hx ↦ h x (sub hc hx)
      ((isOrdinal_omega.mem (sub hc hx)).isTransitive _ (ht _ hx) hkm),
      fun x hx ↦ h' x (sub hc hx)
      ((isOrdinal_omega.mem (sub hc hx)).isTransitive _ (ht _ hx) hlm)⟩
  obtain ⟨-, k, hk, h⟩ := ZFSet.mem_sep.mp ha
  obtain ⟨C, hc, ht⟩ := tail _ hk
  refine ⟨C, hc, fun x hx ↦ ⟨C, hc, fun y hy ↦ ?_⟩⟩
  have e := hl.1 _ (sub hc hx) _ (sub hc hy)
  exact h _ e.1 (e.2 (ht _ hx))

private def Large (f U A x : Z) : Prop := ∃ B ∈ U, ∀ y ∈ B, op f x y ∈ A

/-- For a maximal stable base `F` and any extension `U`, the product `F * U` is again a
stable base extending `F`, so every member of the product belongs to `F`. -/
private theorem mul (hf : f ∈ M) (hl : Law f) (hF : F ∈ M) (hb : Base F)
    (ht : Stable f F) (hu : U ∈ M) (hs : F ⊆ U) (h : Base U)
    (hm : ∀ V ∈ M, F ⊆ V → Base V → Stable f V → V ⊆ F) :
    ∀ A ∈ powersetIn M W, (∃ B ∈ F, ∀ x ∈ B, Large f U A x) → A ∈ F := by
  let G := ZFSet.sep (fun A ↦ ∃ B ∈ F, ∀ x ∈ B, Large f U A x) (powersetIn M W)
  have hw := omega_mem (M := M)
  have hg : G ∈ M := sep_mem_of_definable (by unfold Large op; zfdef) (powersetIn_mem hw)
  have hfg : F ⊆ G := by
    intro A ha
    obtain ⟨B, hb', h'⟩ := ht _ ha
    refine ZFSet.mem_sep.mpr ⟨member hF hb ha, B, hb', fun x hx ↦ ?_⟩
    obtain ⟨C, hc, hh⟩ := h' x hx
    exact ⟨_, hs hc, hh⟩
  have hbase : Base G := by
    refine ⟨fun A ha ↦ ?_, fun k hk ↦ ?_, fun A ha B hb' ↦ ?_⟩
    · obtain ⟨hp, B, hB, he⟩ := ZFSet.mem_sep.mp ha
      refine ⟨((mem_powersetIn hw).mp hp).2, fun k hk ↦ ?_⟩
      obtain ⟨x, hx, hkx⟩ := cofinal hb hB _ hk
      obtain ⟨C, hc, hh⟩ := he x hx
      obtain ⟨y, hy, -⟩ := cofinal h hc _ hk
      exact ⟨_, hh y hy, (hl.1 _ ((hb.1 _ hB).1 hx) _ ((h.1 _ hc).1 hy)).2 hkx⟩
    · obtain ⟨B, hB, hh⟩ := hb.2.1 _ hk
      exact ⟨_, hfg hB, hh⟩
    obtain ⟨hp, C, hc, hh⟩ := ZFSet.mem_sep.mp ha
    obtain ⟨-, D, hd, hh'⟩ := ZFSet.mem_sep.mp hb'
    obtain ⟨E, he, ec, ed⟩ := hb.2.2 _ hc _ hd
    refine ⟨A ∩ B, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hw).mpr
      ⟨inter_mem (trans hg ha) (trans hg hb'), fun _ hx ↦
        ((mem_powersetIn hw).mp hp).2 (ZFSet.mem_inter.mp hx).1⟩, E, he, fun x hx ↦ ?_⟩,
      fun _ hx ↦ (ZFSet.mem_inter.mp hx).1, fun _ hx ↦ (ZFSet.mem_inter.mp hx).2⟩
    obtain ⟨L, hl, hL⟩ := hh x (ec hx)
    obtain ⟨K, hk, hK⟩ := hh' x (ed hx)
    obtain ⟨J, hj, jl, jk⟩ := h.2.2 _ hl _ hk
    exact ⟨J, hj, fun y hy ↦ ZFSet.mem_inter.mpr ⟨hL y (jl hy), hK y (jk hy)⟩⟩
  have stable : Stable f G := by
    intro A ha
    have ha' := trans hg ha
    obtain ⟨-, B, hB, hh⟩ := ZFSet.mem_sep.mp ha
    obtain ⟨C, hc, hC⟩ := ht B hB
    refine ⟨_, hfg hc, fun x hx ↦ ?_⟩
    have hxw := (hb.1 _ hc).1 hx
    have hx' := trans hw hxw
    obtain ⟨D, hd, hD⟩ := hC x hx
    let T := ZFSet.sep (fun y ↦ op f x y ∈ A) W
    have hm : T ∈ M := sep_mem_of_definable (by unfold op; zfdef) hw
    refine ⟨T, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hw).mpr ⟨hm, ZFSet.sep_subset⟩,
      D, hd, fun y hy ↦ ?_⟩, fun _ h ↦ (ZFSet.mem_sep.mp h).2⟩
    obtain ⟨E, he, hE⟩ := hh _ (hD y hy)
    refine ⟨E, he, fun z hz ↦ ?_⟩
    have hyw := (hb.1 _ hd).1 hy
    have hzw := (h.1 _ he).1 hz
    exact ZFSet.mem_sep.mpr ⟨(hl.1 _ hyw _ hzw).1, hl.2 _ hxw _ hyw _ hzw ▸ hE z hz⟩
  exact fun _ ha hh ↦ hm _ hg hfg hbase stable (ZFSet.mem_sep.mpr ⟨ha, hh⟩)

/-- The Ellis argument inside a transitive model. If `U` is an ultrafilter extending a
maximal stable base `F`, intersect the sets in `F` with return sets of members of `U`.
This again gives a stable base, so maximality twice shows `U = F`. -/
private theorem idempotent (hf : f ∈ M) (hl : Law f) :
    ∃ F ∈ M, Base F ∧ Stable f F ∧ Decides (powersetIn M W) F := by
  obtain ⟨F₀, h₀, h₁, h₂⟩ := initial hl M
  obtain ⟨F, hF, -, hb, ht, hm⟩ := maximal True hf h₀ h₁ (fun _ ↦ h₂)
  specialize ht trivial
  obtain ⟨U, hu, hs, h, hd⟩ := extension hf hF hb
  have hm' (V) (hv : V ∈ M) (hs : F ⊆ V) (hb : Base V) (ht : Stable f V) :=
    hm V hv hs hb (fun _ ↦ ht)
  have hmul := mul hf hl hF hb ht hu hs h hm'
  have hw := omega_mem (M := M)
  let cell (B A : Z) := ZFSet.sep (Large f U A) B
  have cm {B A} (hB : B ∈ F) (hA : A ∈ U) : cell B A ∈ M := by
    have hm := trans hu hA
    exact sep_mem_of_definable (by unfold Large op; zfdef) (trans hF hB)
  have meets {B A} (hB : B ∈ F) (hA : A ∈ U) : ∃ x ∈ B, Large f U A x := by
    by_contra! hn
    have hcp : W \ A ∈ powersetIn M W := (mem_powersetIn hw).mpr
      ⟨sdiff_mem hw (trans hu hA), fun _ hx ↦ (ZFSet.mem_sdiff.mp hx).1⟩
    have hg : W \ A ∈ F := by
      refine hmul _ hcp ⟨B, hB, fun x hx ↦ ?_⟩
      have hxw := (hb.1 _ hB).1 hx
      have hx' := trans hw hxw
      have ha' := trans hu hA
      let T := ZFSet.sep (fun y ↦ op f x y ∈ A) W
      have hm : T ∈ M := sep_mem_of_definable (by unfold op; zfdef) hw
      obtain ⟨C, hc, he | he⟩ := hd T ((mem_powersetIn hw).mpr ⟨hm, ZFSet.sep_subset⟩)
      · exact (hn x hx ⟨C, hc, fun _ hy ↦ (ZFSet.mem_sep.mp (he hy)).2⟩).elim
      exact ⟨C, hc, fun y hy ↦ ZFSet.mem_sdiff.mpr ⟨(hl.1 _ hxw _ ((h.1 _ hc).1 hy)).1,
        fun he' ↦ he y hy (ZFSet.mem_sep.mpr ⟨(h.1 _ hc).1 hy, he'⟩)⟩⟩
    obtain ⟨D, hd, da, dc⟩ := h.2.2 _ hA _ (hs hg)
    obtain ⟨x, hx, -⟩ := cofinal h hd _ ZFSet.omega_zero
    exact (ZFSet.mem_sdiff.mp (dc hx)).2 (da hx)
  let H := ZFSet.sep (fun D ↦ ∃ B ∈ F, ∃ A ∈ U, ∀ x ∈ B, Large f U A x → x ∈ D)
    (powersetIn M W)
  have hH : H ∈ M := sep_mem_of_definable (by unfold Large op; zfdef) (powersetIn_mem hw)
  have hfh : F ⊆ H := fun B hB ↦ ZFSet.mem_sep.mpr
    ⟨member hF hb hB, B, hB, B, hs hB, fun _ hx _ ↦ hx⟩
  have ch {B A} (hB : B ∈ F) (hA : A ∈ U) : cell B A ∈ H :=
    ZFSet.mem_sep.mpr ⟨(mem_powersetIn hw).mpr ⟨cm hB hA, fun _ hx ↦
      (hb.1 _ hB).1 (ZFSet.mem_sep.mp hx).1⟩, B, hB, A, hA,
      fun _ hx h ↦ ZFSet.mem_sep.mpr ⟨hx, h⟩⟩
  have hbase : Base H := by
    refine ⟨fun D hD ↦ ?_, fun k hk ↦ ?_, fun D hD E hE ↦ ?_⟩
    · obtain ⟨hp, B, hB, A, hA, hh⟩ := ZFSet.mem_sep.mp hD
      apply infinite_of_meets hb ((mem_powersetIn hw).mp hp).2
      intro C hc
      obtain ⟨L, hl, lb, lc⟩ := hb.2.2 _ hB _ hc
      obtain ⟨x, hx, h'⟩ := meets hl hA
      exact ⟨x, lc hx, hh x (lb hx) h'⟩
    · obtain ⟨B, hB, hh⟩ := hb.2.1 _ hk
      exact ⟨_, hfh hB, hh⟩
    obtain ⟨-, B, hB, A, hA, hh⟩ := ZFSet.mem_sep.mp hD
    obtain ⟨-, B', hB', A', hA', hh'⟩ := ZFSet.mem_sep.mp hE
    obtain ⟨L, hl, lb, lb'⟩ := hb.2.2 _ hB _ hB'
    obtain ⟨K, hk, ka, ka'⟩ := h.2.2 _ hA _ hA'
    refine ⟨_, ch hl hk, ?_, ?_⟩
    · intro x hx
      obtain ⟨hx, C, hc, he⟩ := ZFSet.mem_sep.mp hx
      exact hh x (lb hx) ⟨C, hc, fun _ hy ↦ ka (he _ hy)⟩
    intro x hx
    obtain ⟨hx, C, hc, he⟩ := ZFSet.mem_sep.mp hx
    exact hh' x (lb' hx) ⟨C, hc, fun _ hy ↦ ka' (he _ hy)⟩
  have stable : Stable f H := by
    intro D hD
    obtain ⟨-, B, hB, A, hA, hh⟩ := ZFSet.mem_sep.mp hD
    obtain ⟨L, hl', he⟩ := ht _ hB
    refine ⟨_, ch hl' hA, fun x hx ↦ ?_⟩
    obtain ⟨hx, C, hc, hC⟩ := ZFSet.mem_sep.mp hx
    obtain ⟨K, hk, hK⟩ := he _ hx
    refine ⟨_, ch hk hc, fun y hy ↦ ?_⟩
    obtain ⟨hy, E, he, hE⟩ := ZFSet.mem_sep.mp hy
    refine hh _ (hK _ hy) ⟨E, he, fun z hz ↦ ?_⟩
    rw [hl.2 _ ((hb.1 _ hl').1 hx) _ ((hb.1 _ hk).1 hy) _ ((h.1 _ he).1 hz)]
    exact hC _ (hE _ hz)
  have hu' : U ⊆ F := by
    intro A ha
    obtain ⟨B, hB, -⟩ := hb.2.1 _ ZFSet.omega_zero
    exact hmul _ (member hu h ha) ⟨_, hm' _ hH hfh hbase stable (ch hB ha),
      fun _ hx ↦ (ZFSet.mem_sep.mp hx).2⟩
  exact ⟨F, hF, hb, ht, by
    rwa [show F = U from ZFSet.ext fun _ ↦ ⟨fun h ↦ hs h, fun h ↦ hu' h⟩]⟩

private theorem sfip {D : Z} (hF : F ∈ M) (hb : Base F) (hd : D ⊆ F) (hne : D ≠ ∅) :
    HasSFIPIn M D := by
  refine ⟨fun _ h ↦ member hF hb (hd h), hne, fun K _ hs _ hk n hn ↦ ?_⟩
  have aux (S : Set Z) (h : S.Finite) (hs : ∀ A ∈ S, A ∈ F) :
      ∃ B ∈ F, ∀ A ∈ S, B ⊆ A := by
    induction S, h using Set.Finite.induction_on with
    | empty =>
      obtain ⟨A, ha, -⟩ := hb.2.1 n hn
      exact ⟨A, ha, fun _ h ↦ h.elim⟩
    | @insert A S _ _ ih =>
      obtain ⟨B, hB, h⟩ := ih fun _ ha ↦ hs _ (.inr ha)
      obtain ⟨C, hc, ca, cb⟩ := hb.2.2 _ (hs A (.inl rfl)) _ hB
      exact ⟨C, hc, fun _ he ↦ he.elim (fun h ↦ h.symm ▸ ca)
        fun h' _ hx ↦ h _ h' (cb hx)⟩
  obtain ⟨B, hB, h⟩ := aux _ hk.finite fun _ he ↦ hd (hs he)
  obtain ⟨x, hx, hnx⟩ := cofinal hb hB _ hn
  exact ⟨x, (hb.1 _ hB).1 hx, hnx, fun A ha ↦ h A ha hx⟩

private theorem transfer {N : Set Z} [TransitiveModel N]
    (h : OmegaCovers M N) (hma : MartinAxiomAleph1In M) : Principle N := by
  intro f hf hfs hl
  have hw := omega_mem (M := M)
  have hp := prod_mem hw hw
  have he := h.powersetIn_eq (prod_mem hp hw) (isCountableIn_prod hp hw
    (isCountableIn_prod hw hw isCountableIn_omega isCountableIn_omega) isCountableIn_omega)
  have hf' : f ∈ M := ((mem_powersetIn (prod_mem hp hw)).mp
    (he ▸ (mem_powersetIn (h.subset (prod_mem hp hw))).mpr ⟨hf, hfs⟩)).1
  obtain ⟨F, hF, hb, ht, hd⟩ := idempotent hf' hl
  refine ⟨F, h.subset hF, hb, ht, by rwa [h.powersetIn_omega_eq], fun D hm hs hi ↦ ?_⟩
  obtain ⟨C, hc, hdc, hcf, hci⟩ := h.exists_cover _ hF D hm hs hi
  by_cases he : C = ∅
  · obtain ⟨B, hB, -⟩ := hb.2.1 _ ZFSet.omega_zero
    exact ⟨B, h.subset (trans hF hB), hb.1 _ hB,
      fun _ h ↦ (ZFSet.notMem_empty _ (he ▸ hdc h)).elim⟩
  obtain ⟨X, hx, hxi, hh⟩ := exists_pseudointersection_of_sigmaCentred
    aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In hma.sigmaCentred
    hc hci (sfip hF hb hcf he)
  exact ⟨X, h.subset (trans (powersetIn_mem hw) hx), hxi, fun _ hh' ↦ hh _ (hdc hh')⟩

open CardinalCharacteristics
open scoped Cardinal

/-- A small tower number, a larger bounding number and idempotent filter bases on the
natural numbers with pseudointersections for all subfamilies of size at most ℵ₁. -/
public def Hypothesis : Prop :=
  towerNumber = ℵ₁ ∧ CardinalCharacteristics.boundingNumber ≠ ℵ₁ ∧ Principle Set.univ

/-- The joint hypothesis holds in the extension adding subsets of the first uncountable
ordinal before the ccc iteration for Martin's axiom. -/
public noncomputable def consistent : ConsistentWithZFC Hypothesis := by
  apply Classical.choice
  obtain ⟨M, _, hgch, _⟩ := exists_ctm_constructible.{0}
  obtain ⟨b, hb, hbf, hit⟩ := exists_fsBookkeeping_of_gch (M := M.carrier) hgch
  let P := fsIterPoset M.carrier b hb hbf (aleph2In M.carrier) (ZFSet.mem_insert _ _)
  obtain ⟨G, hg, N, h, -, hn⟩ := exists_powerExtension M (gchIn_implies_chIn hgch) P
    (fsIter_hasCCC M hb hbf _ _)
  have hma := fsIter_satisfies_MA_aleph1 M hb hbf hit hg
  have ht : TowerNumberEqAleph1In N.carrier := by
    by_contra h
    exact hn (existsQSetIn_of_not_towerNumberEqAleph1In h).powerAleph1EqContinuumIn
  have hB : ¬ BoundingNumberEqAleph1In N.carrier :=
    fun hb ↦ martinAxiomAleph1In_implies_not_boundingNumberEqAleph1In hma
      (h.boundingNumberEqAleph1In_iff.mp hb)
  have t : HasSentence TowerNumberEqAleph1In.{0} := ⟨_, isSentence_towerNumberEqAleph1Sentence,
    fun _ _ ↦ satisfies_towerNumberEqAleph1Sentence_iff⟩
  have b : HasSentence BoundingNumberEqAleph1In.{0} := ⟨_,
    isSentence_boundingNumberEqAleph1Sentence,
    fun _ _ ↦ satisfies_boundingNumberEqAleph1Sentence_iff⟩
  exact ((CTM.Witnesses.of_sentence t towerNumberEqAleph1In_univ_iff ht).and
    ((CTM.Witnesses.of_sentence b.not (not_congr boundingNumberEqAleph1In_univ_iff) hB).and
      (CTM.Witnesses.of_sentence expressible Iff.rfl (transfer h hma)))).consistent

private theorem plus : ∃ f : Z, f ⊆ ZFSet.prod (ZFSet.prod W W) W ∧
    Law f ∧ ∀ n m : ℕ, op f (zfNat n) (zfNat m) = zfNat (n + m) := by
  have decomp (p : ZFSet.prod W W) : ∃ n m : ℕ, p.val = ZFSet.pair (zfNat n) (zfNat m) := by
    obtain ⟨x, hx, y, hy, he⟩ := ZFSet.mem_prod.mp p.property
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hx
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hy
    exact ⟨n, m, he⟩
  choose i j he using decomp
  let f := funGraph (ZFSet.prod W W) (fun p ↦ zfNat (i p + j p))
  have spec (n m : ℕ) : op f (zfNat n) (zfNat m) = zfNat (n + m) := by
    have hp := ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega.{0} n, zfNat_mem_omega m⟩
    obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp (he ⟨_, hp⟩)
    unfold op f
    rw [apply_funGraph _ hp]
    exact congrArg zfNat (congrArg₂ Nat.add (zfNat_injective h₁).symm (zfNat_injective h₂).symm)
  refine ⟨f, (isFunc_funGraph (fun p ↦ zfNat_mem_omega (i p + j p))).1,
    ⟨fun x hx y hy ↦ ?_, fun x hx y hy z hz ↦ ?_⟩, spec⟩
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hx
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hy
    rw [spec]
    exact ⟨zfNat_mem_omega _, zfNat_subset_iff.mpr (Nat.le_add_right ..)⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hx
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hy
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hz
  rw [spec, spec, spec, spec, Nat.add_assoc]

open Cardinal hiding univ
open Set Filter

/-- On the common pseudointersection all translated colourings stabilize. A large enough
translation also preserves the limiting colour of each translate. -/
private theorem simultaneous {ι : Type} (hi : #ι ≤ ℵ₁) (hp : Principle Set.univ)
    (c : ι → ℕ → Bool) :
    ∃ X : Set ℕ, X.Infinite ∧ ∃ b : ι → ℕ → Bool, ∀ i n, ∃ k : ℕ, ∀ x ∈ X, k < x →
      c i (n + x) = b i n ∧ b i (n + x) = b i n := by
  obtain ⟨f, hs, hl, he⟩ := plus
  obtain ⟨F, -, hb, ht, hd, hpi⟩ := hp f (mem_univ _) hs hl
  have choice (i : ι) (n : ℕ) : ∃ A ∈ F, ∃ b : Bool, ∀ m : ℕ, zfNat m ∈ A →
      c i (n + m) = b := by
    obtain ⟨A, ha, h | h⟩ := hd _ (codeSetNat_mem_powerset_omega {m | c i (n + m) = true})
    · exact ⟨A, ha, true, fun _ hm ↦ zfNat_mem_codeSetNat_iff.mp (h hm)⟩
    exact ⟨A, ha, false, fun m hm ↦ Bool.eq_false_iff.mpr fun hh ↦
      h _ hm (zfNat_mem_codeSetNat_iff.mpr hh)⟩
  choose A ha b hc using choice
  choose B hB hB' using fun i n ↦ ht _ (ha i n)
  choose D hD da db using fun i n ↦ hb.2.2 _ (ha i n) _ (hB i n)
  let E := ZFSet.range (fun p : ι × ℕ ↦ D p.1 p.2)
  have hEF : E ⊆ F := by
    intro X hx
    obtain ⟨⟨i, n⟩, rfl⟩ := ZFSet.mem_range.mp hx
    exact hD i n
  have hE : HasInjectionIn Set.univ E (aleph1In Set.univ) := by
    rw [hasInjectionIn_univ_iff, card_aleph1In_univ]
    have hle : E.card ≤ #(ι × ℕ) := by
      simpa using ZFSet.lift_card_range_le.{0, 0} (f := fun p : ι × ℕ ↦ D p.1 p.2)
    rw [mk_prod, lift_id, lift_id, mk_nat] at hle
    exact hle.trans (mul_le_of_le (aleph0_le_aleph 1) hi (aleph0_le_aleph 1))
  obtain ⟨X, -, hiX, hX⟩ := hpi E (mem_univ _) hEF hE
  refine ⟨decodeSetNat X, isInfiniteSubOmega_codeSetNat_iff.mp ?_, b, fun i n ↦ ?_⟩
  · rwa [codeSetNat_decodeSetNat hiX.1]
  obtain ⟨k, hk, hh⟩ := hX (D i n) (ZFSet.mem_range.mpr ⟨(i, n), rfl⟩)
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  refine ⟨k, fun x hx hkx ↦ ?_⟩
  have hx' := hh (zfNat x) hx (zfNat_mem_iff.mpr hkx)
  refine ⟨hc i n x (da i n hx'), ?_⟩
  obtain ⟨C, hC, h⟩ := hB' i n _ (db i n hx')
  obtain ⟨L, hL, lc, la⟩ := hb.2.2 _ hC _ (ha i (n + x))
  obtain ⟨y, hy, -⟩ := cofinal hb hL _ ZFSet.omega_zero
  obtain ⟨y, rfl⟩ := mem_omega_iff.mp ((hb.1 _ hL).1 hy)
  have hy' := h _ (lc hy)
  rw [he] at hy'
  rw [← hc i (n + x) y (la hy), Nat.add_assoc, hc i n _ hy']

private theorem thin {X : Set ℕ} (hX : X.Infinite) (g : ℕ → ℕ) :
    ∃ A ⊆ X, A.Infinite ∧ ∀ x ∈ A, ∀ y ∈ A, x < y → g x < y := by
  choose step hstep hgt using fun n ↦ hX.exists_gt (max n (g n))
  let a : ℕ → ℕ := Nat.rec (step 0) fun _ x ↦ step x
  have hs : StrictMono a := strictMono_nat_of_lt_succ fun n ↦
    lt_of_le_of_lt (le_max_left _ _) (hgt (a n))
  refine ⟨range a, ?_, infinite_range_of_injective hs.injective, ?_⟩
  · rintro _ ⟨_ | n, rfl⟩
    · exact hstep 0
    exact hstep (a n)
  rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hij
  have h : g (a i) < a (i + 1) := lt_of_le_of_lt (le_max_right _ _) (hgt (a i))
  exact h.trans_le (hs.monotone (hs.lt_iff_lt.mp hij))

private def Homogeneous (C : Set (ℕ → Bool)) : Prop :=
  ∃ A : Set ℕ, A.Infinite ∧ ∀ c ∈ C, ∃ (b : Bool) (N : ℕ),
    ∀ m ∈ {m : ℕ | ∃ F : Finset ℕ, F.Nonempty ∧ (↑F : Set ℕ) ⊆ A \ Iio N ∧ F.sum id = m},
      c m = b

/-- Bound the thresholds of every translate by a sum of numbers at most `m`. Select the
next point after `m` above the bound. Every colouring then works on a tail. -/
private theorem small (h : Hypothesis) (C : Set (ℕ → Bool)) (hle : #C ≤ ℵ₁) :
    Homogeneous C := by
  obtain ⟨X, hX, b, h⟩ := simultaneous hle h.2.2 (fun i : C ↦ i.val)
  choose k hk using h
  let d (i : C) (m : ℕ) := (Finset.Iic ((Finset.Iic m).sum id)).sup (k i)
  have hcard : #(range d) < CardinalCharacteristics.boundingNumber :=
    mk_range_le.trans_lt (hle.trans_lt (aleph_one_le_boundingNumber.lt_of_ne h.2.1.symm))
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt hcard
  obtain ⟨A, ha, hi, hs⟩ := thin hX g
  refine ⟨A, hi, fun c hc ↦ ?_⟩
  let i : C := ⟨c, hc⟩
  obtain ⟨N, hn⟩ := eventually_atTop.1 (hg _ (mem_range_self i))
  let K := max N (k i 0 + 1)
  have aux (F : Finset ℕ) (hF : (F : Set ℕ) ⊆ A \ Iio K) :
      b i (F.sum id) = b i 0 ∧ (F.Nonempty → c (F.sum id) = b i 0) := by
    induction F using Finset.induction_on_max with
    | empty => simp
    | insert x F hx ih =>
      have hx' := hF (Finset.mem_insert_self x F)
      have hsub : (F : Set ℕ) ⊆ A \ Iio K := fun y hy ↦ hF (Finset.mem_insert_of_mem hy)
      have hlt : k i (F.sum id) < x := by
        rcases F.eq_empty_or_nonempty with rfl | hne
        · rw [Finset.sum_empty]
          exact lt_of_lt_of_le (Nat.lt_succ_self _) ((le_max_right _ _).trans (not_lt.mp hx'.2))
        let m := F.max' hne
        have hm : m ∈ F := F.max'_mem _
        have hm' := hsub hm
        have hFle : F ⊆ Finset.Iic m := fun y hy ↦ Finset.mem_Iic.mpr (F.le_max' y hy)
        have hsum : F.sum id ≤ (Finset.Iic m).sum id :=
          Finset.sum_le_sum_of_subset_of_nonneg hFle (fun _ _ _ ↦ Nat.zero_le _)
        have hdk : k i (F.sum id) ≤ d i m :=
          Finset.le_sup (f := k i) (Finset.mem_Iic.mpr hsum)
        exact hdk.trans_lt ((hn m ((le_max_left _ _).trans (not_lt.mp hm'.2))).trans_lt
          (hs m hm'.1 x hx'.1 (hx m hm)))
      obtain ⟨hcol, hb⟩ := hk i _ x (ha hx'.1) hlt
      rw [Finset.sum_insert (fun h ↦ lt_irrefl _ (hx x h)), id_eq, add_comm]
      exact ⟨hb.trans (ih hsub).1, fun _ ↦ hcol.trans (ih hsub).1⟩
  refine ⟨b i 0, K, ?_⟩
  rintro _ ⟨F, hne, hs, rfl⟩
  exact (aux F hs).2 hne

private theorem large : ¬ Homogeneous univ := by
  classical
  rintro ⟨A, hi, h⟩
  obtain ⟨B, -, h₁, h₂⟩ := exists_subset_splits_of_infinite hi
  let c (x : ℕ) := decide (x ∈ B)
  obtain ⟨b, N, hb⟩ := h c (mem_univ _)
  have same (x : ℕ) (hx : x ∈ A) (hn : N < x) : c x = b :=
    hb x ⟨{x}, Finset.singleton_nonempty _, by
      rw [Finset.coe_singleton]
      exact singleton_subset_iff.mpr ⟨hx, hn.not_gt⟩, by simp⟩
  obtain ⟨x, hx, hnx⟩ := h₁.exists_gt N
  obtain ⟨y, hy, hny⟩ := h₂.exists_gt N
  have he := (same x hx.1 hnx).trans (same y hy.1 hny).symm
  simp [c, hx.2, hy.2] at he

/-- In the certified model the Hindman number is strictly above the pseudointersection
number. This proves the positive consistency direction of TBE-OP-2526. -/
public theorem proved (h : Hypothesis) :
    PorterWoodsMonkSetTheory.HindmanNumberStrictlyGtPseudoIntersectionConsistent := by
  let S := {κ : Cardinal.{0} | ∃ C : Set (ℕ → Bool), #C = κ ∧ ¬ Homogeneous C}
  change pseudoIntersectionNumber < sInf S
  obtain ⟨C, he, hn⟩ := show sInf S ∈ S from csInf_mem ⟨_, univ, rfl, large⟩
  rw [← he]
  exact lt_of_le_of_lt (pseudoIntersectionNumber_le_towerNumber.trans h.1.le)
    (lt_of_not_ge fun hle ↦ hn (small h C hle))

end TopologyByExample.OpenProblems.Resolved.TbeOp2526
