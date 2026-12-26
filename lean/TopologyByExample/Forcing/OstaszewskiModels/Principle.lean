/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OstaszewskiModels.Runs

/-!
# The guessing principle for finite sets in a transitive model

The internal form of `TopologyByExample.EscapingGuess`. A sequence `S` gives each countable ordinal
`δ` of the model an increasing sequence of finite sets of countable ordinals. The principle says
that every function of the model on these finite sets is caught at some `δ`, in all classes of
indices given by the function `a`. It passes to every larger model which is kept by the given one.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Runs

open TransitiveModel

/-- The sequence at `δ` has the union `δ` and catches the function `F` in each class of indices. -/
structure EscapesIn (w Φ S a δ F : ZFSet.{u}) : Prop where
  /-- The natural numbers belong to `δ`. -/
  omega : ∀ n ∈ w, n ∈ δ
  /-- The finite sets are subsets of `δ`. -/
  sub : ∀ n ∈ w, ∀ y ∈ Φ, Tr S δ n y → ∀ x ∈ y, x ∈ δ
  /-- The finite sets exhaust `δ`. -/
  cover : ∀ x ∈ δ, ∃ n ∈ w, ∃ y ∈ Φ, Tr S δ n y ∧ x ∈ y
  /-- The values of the function are caught. -/
  catches : ∀ l ∈ w, ∀ m ∈ w, ∃ n ∈ w, m ∈ n ∧ ZFSet.pair n l ∈ a ∧ ∃ y ∈ Φ, ∃ z ∈ Φ,
    Tr S δ n y ∧ (∃ n' ∈ w, n' = insert n n ∧ Tr S δ n' z) ∧ ∃ v ∈ Φ, ZFSet.pair y v ∈ F ∧ v ⊆ z

/-- The relation `S` gives each element of `W` an increasing sequence of members of `Φ`, and `a` is
a function on the natural numbers. -/
structure IsSeq (w W Φ S a : ZFSet.{u}) : Prop where
  /-- The values of the sequence. -/
  value : ∀ δ ∈ W, ∀ n ∈ w, ∃ y ∈ Φ, Tr S δ n y ∧ ∀ y' ∈ Φ, Tr S δ n y' → y' = y
  /-- The sequences increase. -/
  mono : ∀ δ ∈ W, ∀ n ∈ w, ∀ n' ∈ w, n' = insert n n → ∀ y ∈ Φ, ∀ z ∈ Φ, Tr S δ n y →
    Tr S δ n' z → y ⊆ z
  /-- The values of the function on the natural numbers. -/
  label : ∀ n ∈ w, ∃ l ∈ w, ZFSet.pair n l ∈ a ∧ ∀ l' ∈ w, ZFSet.pair n l' ∈ a → l' = l

/-- The sequence `S` and the function `a` satisfy the guessing principle for the functions of the
model `N` on the set `Φ` of finite sets of its countable ordinals. -/
structure IsGuessIn (N : Set ZFSet.{u}) [TransitiveModel N] (Φ S a : ZFSet.{u}) : Prop where
  /-- The members of `Φ` are the finite sets. -/
  fins : IsFins (aleph1In N) Φ
  /-- The sequences increase. -/
  seq : IsSeq ZFSet.omega (aleph1In N) Φ S a
  /-- Every function is caught. -/
  guess : ∀ F ∈ N, ZFSet.IsFunc Φ Φ F → ∃ δ ∈ aleph1In N, EscapesIn ZFSet.omega Φ S a δ F

/-- The guessing principle holds in the model `N`. -/
@[expose] def ExistsGuessIn (N : Set ZFSet.{u}) [TransitiveModel N] : Prop :=
  ∃ Φ ∈ N, ∃ S ∈ N, ∃ a ∈ N, IsGuessIn N Φ S a

/-- The run given by the sequence at `δ` and the indices with value `l`. -/
private def run (Φ S a δ l : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun q ↦ ∃ n ∈ ZFSet.omega, ∃ y ∈ Φ, ∃ z ∈ Φ, ∃ p ∈ ZFSet.prod Φ Φ, p = ZFSet.pair y z ∧
    q = ZFSet.pair n p ∧ ZFSet.pair n l ∈ a ∧ Tr S δ n y ∧
      ∃ n' ∈ ZFSet.omega, n' = insert n n ∧ Tr S δ n' z)
    (ZFSet.prod ZFSet.omega (ZFSet.prod Φ Φ))

private theorem run_mem {M : Set ZFSet.{u}} [TransitiveModel M] {Φ S a δ l : ZFSet.{u}}
    (hΦ : Φ ∈ M) (hS : S ∈ M) (ha : a ∈ M) (hδ : δ ∈ M) (hl : l ∈ M) : run Φ S a δ l ∈ M := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hraw := PureDelta0.bex.{u} 1 (PureDelta0.bex 3 (PureDelta0.bex 4 (PureDelta0.bex 6
    ((PureDelta0.isPair 2 1 0).and ((PureDelta0.isPair 3 0 4).and ((PureDelta0.pair_mem 3 8 9).and
      ((delta0_tr 10 11 3 2).and (PureDelta0.bex 5 ((PureDelta0.isSucc 4 0).and
        (delta0_tr 11 12 0 2))))))))))
  exact sep_mem_of_definable ((hraw.toDefinable1 (M := M)
    [ZFSet.omega, Φ, ZFSet.prod Φ Φ, l, a, S, δ] (by
      simp [hΦ, hS, ha, hδ, hl, hw, prod_mem hΦ hΦ])).of_iff fun _ _ ↦ Iff.rfl)
        (prod_mem hw (prod_mem hΦ hΦ))

private theorem tr_run {Φ S a δ l n y z : ZFSet.{u}} : Tr (run Φ S a δ l) n y z ↔
    n ∈ ZFSet.omega ∧ y ∈ Φ ∧ z ∈ Φ ∧ ZFSet.pair n l ∈ a ∧ Tr S δ n y ∧
      ∃ n' ∈ ZFSet.omega, n' = insert n n ∧ Tr S δ n' z := by
  refine ZFSet.mem_sep.trans ⟨?_, fun ⟨hn, hy, hz, h⟩ ↦ ⟨ZFSet.pair_mem_prod.mpr
    ⟨hn, ZFSet.pair_mem_prod.mpr ⟨hy, hz⟩⟩, n, hn, y, hy, z, hz, _,
      ZFSet.pair_mem_prod.mpr ⟨hy, hz⟩, rfl, rfl, h⟩⟩
  rintro ⟨-, n', hn, y', hy, z', hz, p, -, rfl, he, h⟩
  obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
  exact ⟨hn, hy, hz, h⟩

variable {w W Φ S a δ : ZFSet.{u}}

/-- The sets of a sequence increase with the index. -/
theorem IsSeq.subset_of_mem (h : IsSeq ZFSet.omega W Φ S a) (hδ : δ ∈ W) {m n y z : ZFSet.{u}}
    (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega) (hmn : m ∈ n) (hy : y ∈ Φ) (hz : z ∈ Φ)
    (hmy : Tr S δ m y) (hnz : Tr S δ n z) : y ⊆ z := by
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hn
  have hij : i + 1 ≤ j := (zfNat_mem_zfNat_iff _ _).mp hmn
  clear hmn
  induction j, hij using Nat.le_induction generalizing z with
  | base => exact h.mono δ hδ _ hm _ hn rfl y hy z hz hmy hnz
  | succ j _ ih =>
    obtain ⟨v, hv, hjv, -⟩ := h.value δ hδ _ (zfNat_mem_omega j)
    exact fun x hx ↦ h.mono δ hδ _ (zfNat_mem_omega j) _ hn rfl v hv z hz hjv hnz
      (ih hv (zfNat_mem_omega j) hjv hx)

private theorem isRun_run (h : IsSeq ZFSet.omega W Φ S a) (hδ : δ ∈ W) {F l : ZFSet.{u}}
    (he : EscapesIn ZFSet.omega Φ S a δ F) : IsRun Φ δ (run Φ S a δ l) := by
  refine ⟨ZFSet.sep_subset, fun n hn ↦ he.omega n hn, fun ht x hx ↦ ?_, fun {x} hx ↦ ?_⟩
  · obtain ⟨-, -, hz, -, -, n', hn', -, h'⟩ := tr_run.mp ht
    exact he.sub n' hn' _ hz h' x hx
  · obtain ⟨m, hm, u, hu, hmu, hxu⟩ := he.cover x hx
    refine ⟨m, hm, fun n hn hmn y hy z hz ht ↦ ?_⟩
    obtain ⟨-, -, -, -, hny, -⟩ := tr_run.mp ht
    exact h.subset_of_mem hδ hm hn hmn hu hy hmu hny hxu

/-- **The guessing principle passes to larger models which are kept.** -/
theorem IsGuessIn.of_kept {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
    (hΦ : Φ ∈ M) (hS : S ∈ M) (ha : a ∈ M) (h : IsGuessIn M Φ S a) (h1 : aleph1In N = aleph1In M)
    (hk : Kept M M N (aleph1In M) Φ) : IsGuessIn N Φ S a := by
  refine ⟨h1 ▸ h.fins, h1 ▸ h.seq, fun F hF hFf ↦ ?_⟩
  obtain ⟨F', hF', hFf', hk⟩ := hk F hF hFf
  obtain ⟨δ, hδ, he⟩ := h.guess F' hF' hFf'
  refine ⟨δ, h1 ▸ hδ, he.omega, he.sub, he.cover, fun l hl m hm ↦ ?_⟩
  have hδM := trans aleph1In_mem hδ
  obtain ⟨n, hn, hmn, y, hy, z, hz, ht, hv⟩ := hk δ hδ _
    (run_mem hΦ hS ha hδM (trans omega_mem hl)) (isRun_run h.seq hδ he) (fun m hm ↦ by
      obtain ⟨n, hn, hmn, hnl, y, hy, z, hz, hny, hnz, hv⟩ := he.catches l hl m hm
      exact ⟨n, hn, hmn, y, hy, z, hz, tr_run.mpr ⟨hn, hy, hz, hnl, hny, hnz⟩, hv⟩) m hm
  obtain ⟨-, -, -, hnl, hny, hnz⟩ := tr_run.mp ht
  exact ⟨n, hn, hmn, hnl, y, hy, z, hz, hny, hnz, hv⟩

end TopologyByExample.Forcing.Runs
