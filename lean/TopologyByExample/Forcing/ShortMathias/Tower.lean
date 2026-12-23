/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ShortMathias.Stage
public import TopologyByExample.Forcing.CompactnessFails.Levels
public import TopologyByExample.Forcing.UltrafilterTower.Internal
import TopologyByExample.Forcing.Internal.Selector
import all TopologyByExample.Forcing.PPoint.CH
import all TopologyByExample.Forcing.Miller.Cardinals

/-!
# Towers from unsplit reals over increasing levels

Suppose the reals are covered by an increasing sequence of ω₁ levels and over each level there
is an unsplit real. At each step split a pseudointersection of the previous sets into two infinite
pieces. In a level containing one of the pieces and the reals to be decided, map the naturals
cofinally into the piece. The image of a real unsplit over this level is the next tower member.
It is strictly below all preceding members, since it misses the other piece.

The internal recursion adapts the construction in `TopologyByExample.Forcing.PPoint.CH`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ShortMathias

open TransitiveModel CompactnessFails

variable {M N K : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N] [TransitiveModel K]
  {V : ZFSet.{u} → Set ZFSet.{u}} {Y A : ZFSet.{u}}

/-- Restrict an unsplit real to any infinite set in the ground model by a cofinal map. -/
theorem Unsplit.inside (h : Unsplit K Y) (hY : Y ∈ N) (hKN : K ⊆ N)
    (hA : A ∈ K) (hi : IsInfiniteSubOmega A) : ∃ Z ∈ N, Z ⊆ A ∧ Unsplit K Z := by
  have hw := omega_mem (M := K)
  obtain ⟨f, hf, hff, hbig⟩ := exists_selector_of_definable
    (P := fun n k ↦ k ∈ A ∧ n ∈ k) hw hw (by zfdef) fun n hn ↦ by
      obtain ⟨x, hx, hnx⟩ := hi.2 n hn
      exact ⟨x, hi.1 hx, hx, hnx⟩
  have hfn := isFunction_of_isFunc hff
  have hp {n} (hn : n ∈ ZFSet.omega) :=
    pair_apply_mem hfn ((dom_eq_of_isFunc hff).symm ▸ hn)
  have hfN := hKN hf
  let Z := ZFSet.sep (fun x ↦ ∃ n ∈ Y, ZFSet.pair n x ∈ f) ZFSet.omega
  have hZ : Z ∈ N := sep_mem_of_definable (by zfdef) omega_mem
  refine ⟨Z, hZ, fun x hx ↦ ?_, ⟨ZFSet.sep_subset, fun k hk ↦ ?_⟩, fun X hX _ ↦ ?_⟩
  · obtain ⟨-, n, hn, hnx⟩ := ZFSet.mem_sep.mp hx
    exact apply_eq_of_mem hfn hnx ▸ (hbig n (h.1.1 hn)).1
  · obtain ⟨n, hn, hkn⟩ := h.1.2 k hk
    have hfw := apply_mem_codomain hff (h.1.1 hn)
    exact ⟨_, ZFSet.mem_sep.mpr ⟨hfw, n, hn, hp (h.1.1 hn)⟩,
      (isOrdinal_omega.mem hfw).isTransitive _ (hbig _ (h.1.1 hn)).2 hkn⟩
  · let B := ZFSet.sep (fun n ↦ ∃ x ∈ X, ZFSet.pair n x ∈ f) ZFSet.omega
    have hB : B ∈ K := sep_mem_of_definable (by zfdef) hw
    have key {k} (hk : k ∈ ZFSet.omega) : ∃ b ∈ ZFSet.omega, ∀ x ∈ Z, b ∈ x →
        ∃ n ∈ Y, k ∈ n ∧ ZFSet.pair n x ∈ f := by
      obtain ⟨b, hb, hb'⟩ := MillerApproximationIn.prefix_bound (mem_omegaFunsIn.mpr ⟨hf, hff⟩)
        (ZFSet.omega_succ hk)
      refine ⟨b, hb, fun x hx hbx ↦ ?_⟩
      obtain ⟨-, n, hn, hp⟩ := ZFSet.mem_sep.mp hx
      refine ⟨n, hn, ?_, hp⟩
      by_contra hkn
      have hns : n ∈ insert k k := by
        rcases (isOrdinal_omega.mem (h.1.1 hn)).mem_trichotomous
            (isOrdinal_omega.mem hk) with h | rfl | h
        · exact ZFSet.mem_insert_of_mem _ h
        · exact ZFSet.mem_insert _ _
        · exact (hkn h).elim
      exact ZFSet.mem_irrefl _ (hb' n hns ((apply_eq_of_mem hfn hp).symm ▸ hbx))
    rcases h.2 B hB ZFSet.sep_subset with ⟨k, hk, hs⟩ | ⟨k, hk, hs⟩
    · obtain ⟨b, hb, he⟩ := key hk
      refine .inl ⟨b, hb, fun x hx hbx ↦ ?_⟩
      obtain ⟨n, hn, hkn, hp⟩ := he x hx hbx
      obtain ⟨-, y, hy, hpy⟩ := ZFSet.mem_sep.mp (hs n hn hkn)
      exact (hfn.2 _ _ _ hp hpy).symm ▸ hy
    · obtain ⟨b, hb, he⟩ := key hk
      refine .inr ⟨b, hb, fun x hx hbx ↦ ?_⟩
      obtain ⟨n, hn, hkn, hp⟩ := he x hx hbx
      exact ZFSet.mem_sdiff.mpr ⟨(ZFSet.mem_sep.mp hx).1, fun hxX ↦
        (ZFSet.mem_sdiff.mp (hs n hn hkn)).2 (ZFSet.mem_sep.mpr ⟨h.1.1 hn, x, hxX, hp⟩)⟩

private theorem inside_level (hV : IsLevels M N V)
    (hu : ∀ β ∈ aleph1In N, ∃ Y ∈ N, Unsplit (V β) Y)
    {α} (hα : α ∈ aleph1In N) (hA : A ∈ N) (hi : IsInfiniteSubOmega A) :
    ∃ Z ∈ N, Z ⊆ A ∧ Unsplit (V α) Z := by
  obtain ⟨β, hβ, hAβ⟩ := hV.cover _ omega_mem (hasInjectionIn_refl omega_mem) _ hA hi.1
  obtain ⟨γ, hγ, hαγ, hAγ⟩ : ∃ γ ∈ aleph1In N, V α ⊆ V γ ∧ A ∈ V γ := by
    rcases (isOrdinal_aleph1In.mem hα).mem_trichotomous
        (isOrdinal_aleph1In.mem hβ) with hab | rfl | hba
    · exact ⟨_, hβ, hV.mono _ hβ _ hab, hAβ⟩
    · exact ⟨_, hα, subset_rfl, hAβ⟩
    · exact ⟨_, hα, subset_rfl, hV.mono _ hα _ hba hAβ⟩
  have := hV.model γ hγ
  obtain ⟨Y, hY, h⟩ := hu γ hγ
  obtain ⟨Z, hZ, hs, hi, hu⟩ := h.inside hY (hV.sub γ hγ) hAγ hi
  exact ⟨Z, hZ, hs, hi, fun X hX ↦ hu X (hαγ hX)⟩

private def Next (P S α t Y : ZFSet.{u}) : Prop :=
  IsInfiniteSubOmega Y ∧
    (∀ β ∈ α, ∀ T ∈ P, ZFSet.pair β T ∈ t → AlmostSubset Y T ∧ ¬ AlmostSubset T Y) ∧
    ∀ X ∈ P, ZFSet.pair α X ∈ S →
      AlmostSubset Y X ∨ ∃ k ∈ ZFSet.omega, ∀ n ∈ Y, k ∈ n → n ∉ X

private theorem next_def {P S : ZFSet.{u}} (hP : P ∈ N) (hS : S ∈ N) :
    Definable3 N (Next P S) := by
  have hw := omega_mem (M := N)
  unfold Next IsInfiniteSubOmega AlmostSubset
  zfdef

private theorem next_exists (hV : IsLevels M N V)
    (hu : ∀ β ∈ aleph1In N, ∃ Y ∈ N, Unsplit (V β) Y)
    {S : ZFSet.{u}} (hS : ∀ β ∈ aleph1In N, ∀ x, x ⊆ ZFSet.omega →
      (ZFSet.pair β x ∈ S ↔ x ∈ V β)) {α T : ZFSet.{u}} (ha : α ∈ aleph1In N)
    (ht : T ∈ N) (hT : ZFSet.IsFunc α (powersetIn N ZFSet.omega) T)
    (hi : ∀ β ∈ α, IsInfiniteSubOmega (apply T β))
    (hm : ∀ γ ∈ α, ∀ β ∈ γ,
      AlmostSubset (apply T γ) (apply T β) ∧ ¬ AlmostSubset (apply T β) (apply T γ)) :
    ∃ Y ∈ powersetIn N ZFSet.omega, Next (powersetIn N ZFSet.omega) S α T Y := by
  have hw := omega_mem (M := N)
  have hp : ∃ K ∈ powersetIn N ZFSet.omega,
      IsInfiniteSubOmega K ∧ ∀ β ∈ α, AlmostSubset K (apply T β) := by
    by_contra! h
    exact not_isCountableIn_of_isTowerIn (trans aleph1In_mem ha) ht
      ⟨isOrdinal_aleph1In.mem ha, hT, hi, fun β _ γ hg hbg ↦ hm γ hg β hbg, h⟩
      (isCountableIn_of_mem_aleph1In ha)
  obtain ⟨K, hK, hk, hbelow⟩ := hp
  obtain ⟨A, hA, D, -, has, hds, hdis, ha', hd⟩ :=
    exists_disjoint_infinite_split ((mem_powersetIn hw).mp hK).1 hk
  obtain ⟨Y, hY, hya, hy, hdec⟩ := inside_level hV hu ha hA ha'
  have hys : Y ⊆ K := fun _ h ↦ has (hya h)
  refine ⟨Y, (mem_powersetIn hw).mpr ⟨hY, hy.1⟩, hy, ?_, fun X hX hp ↦ ?_⟩
  · intro β hb X _ hx
    obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hT) hx
    refine ⟨(AlmostSubset.of_subset hys).trans (hbelow _ hb) hy.1, fun h ↦ ?_⟩
    obtain ⟨n, hn, hsub⟩ := (hbelow β hb).trans h hk.1
    obtain ⟨k, hk, hnk⟩ := hd.2 n hn
    have hmem : k ∈ A ∩ D := ZFSet.mem_inter.mpr ⟨hya (hsub k (hds hk) hnk), hk⟩
    exact ZFSet.notMem_empty k (hdis ▸ hmem)
  · have hx := ((mem_powersetIn hw).mp hX).2
    refine (hdec X ((hS _ ha _ hx).mp hp) hx).imp_right ?_
    rintro ⟨k, hk, h⟩
    exact ⟨k, hk, fun n hn hkn ↦ (ZFSet.mem_sdiff.mp (h n hn hkn)).2⟩

/-- If each level has an unsplit real in the union, some free ultrafilter in the union
is generated by a decreasing tower of length ω₁. -/
theorem ultrafilterTowerIn_of_levels (hV : IsLevels M N V)
    (hu : ∀ β ∈ aleph1In N, ∃ Y ∈ N, Unsplit (V β) Y) : UltrafilterTowerIn N := by
  obtain ⟨S, hS, hlevel⟩ := hV.level _ omega_mem (hasInjectionIn_refl omega_mem)
  have hw := omega_mem (M := N)
  have hP := powersetIn_mem hw
  have ho := aleph1In_mem (M := N)
  obtain ⟨T, hT, hTf, hrec⟩ := exists_recursion_of_definable ho isOrdinal_aleph1In hP
    ((mem_powersetIn hw).mpr ⟨hw, fun _ h ↦ h⟩) (next_def hP hS)
  have hfT := isFunction_of_isFunc hTf
  have hval {α : ZFSet.{u}} (ha : α ∈ aleph1In N) := apply_mem_codomain hTf ha
  have hpair {α : ZFSet.{u}} (ha : α ∈ aleph1In N) :=
    pair_apply_mem hfT ((dom_eq_of_isFunc hTf).symm ▸ ha)
  have key : ∀ α ∈ aleph1In N,
      Next (powersetIn N ZFSet.omega) S α (restrict T α) (apply T α) := by
    intro α
    induction α using ZFSet.inductionOn with
    | h α ih =>
      intro ha
      have htα := isOrdinal_aleph1In.isTransitive α ha
      have hφ := isOrdinal_aleph1In.mem ha
      have heq (β) (hb : β ∈ α) :=
        apply_restrict hfT ((dom_eq_of_isFunc hTf).symm ▸ htα hb) hb
      apply hrec _ ha
      apply next_exists hV hu hlevel ha (restrict_mem hT (trans ho ha))
        (PPointConstruction.restrict_function hTf htα)
      · intro β hb
        rw [heq _ hb]
        exact (ih β hb (htα hb)).1
      intro γ hg β hb
      have hb' := hφ.isTransitive _ hg hb
      rw [heq _ hg, heq _ hb']
      exact (ih γ hg (htα hg)).2.1 β hb _ (hval (htα hb'))
        (pair_mem_restrict.mpr ⟨hpair (htα hb'), hb⟩)
  let A := ZFSet.sep (fun z ↦ ∃ α ∈ aleph1In N, ∃ Y ∈ powersetIn N ZFSet.omega,
      ∃ n ∈ Y, ZFSet.pair α Y ∈ T ∧ z = ZFSet.pair α n) (ZFSet.prod (aleph1In N) ZFSet.omega)
  have hA : A ∈ N := sep_mem_of_definable (by zfdef) (prod_mem ho hw)
  have hmem {α n : ZFSet.{u}} (ha : α ∈ aleph1In N) : ZFSet.pair α n ∈ A ↔ n ∈ apply T α := by
    refine ZFSet.mem_sep.trans ⟨?_, fun h ↦ ⟨ZFSet.pair_mem_prod.mpr
      ⟨ha, (key α ha).1.1 h⟩, α, ha, _, hval ha, n, h, hpair ha, rfl⟩⟩
    rintro ⟨-, β, -, Y, -, m, hm, hp, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    rwa [apply_eq_of_mem hfT hp]
  refine ⟨A, hA, ⟨fun α ha k hk ↦ ?_, fun β hb α ha ↦ ?_⟩, fun B hB ↦ ?_⟩
  · obtain ⟨n, hn, hkn⟩ := (key α ha).1.2 k hk
    exact ⟨n, (key α ha).1.1 hn, hkn, (hmem ha).mpr hn⟩
  · have ha' := isOrdinal_aleph1In.isTransitive β hb ha
    obtain ⟨k, hk, h⟩ := ((key β hb).2.1 α ha _ (hval ha')
      (pair_mem_restrict.mpr ⟨hpair ha', ha⟩)).1
    exact ⟨k, hk, fun n _ hkn hn ↦ (hmem ha').mpr (h n ((hmem hb).mp hn) hkn)⟩
  · have hs : B ∩ ZFSet.omega ⊆ ZFSet.omega := fun _ h ↦ (ZFSet.mem_inter.mp h).2
    have hBW := inter_mem hB hw
    obtain ⟨α, ha, hα⟩ := hV.cover _ omega_mem (hasInjectionIn_refl omega_mem) _ hBW hs
    refine ⟨α, ha, ?_⟩
    rcases (key α ha).2.2 _ ((mem_powersetIn hw).mpr ⟨hBW, hs⟩) ((hlevel _ ha _ hs).mpr hα)
      with ⟨k, hk, h⟩ | ⟨k, hk, h⟩
    · exact .inr ⟨k, hk, fun n _ hkn hn ↦ (ZFSet.mem_inter.mp
        (h n ((hmem ha).mp hn) hkn)).1⟩
    · exact .inl ⟨k, hk, fun n hw hkn hn hx ↦
        h n ((hmem ha).mp hn) hkn (ZFSet.mem_inter.mpr ⟨hx, hw⟩)⟩

end TopologyByExample.Forcing.ShortMathias
