/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.BlockUltrafilters
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Topology.Separation.CompletelyRegular

/-!
# Pseudo-`(α, β)`-compactness can fail first in any prescribed finite power

Let `β` be a singular cardinal, let `β ≤ α` and let `m ≥ 2`. We construct a Tychonoff space `X`
such that `X ^ (m - 1)` is pseudo-`(β, β)`-compact and `X ^ m` is not pseudo-`(α, ℵ₀)`-compact.
This answers a question of W. W. Comfort (Contributed Problem C26 in the problem lists of
*Topology Proceedings* edited by E. Pearl) for all singular `β`.

Choose uniform ultrafilters `q₀, …, q_{m-1}` on `cof β` which are pairwise inequivalent. Each of
them determines a class of ultrafilters on a discrete set `Z` of size `α`, and these classes are
disjoint. The space `X` is a subspace of the product of `m` and the Stone-Čech compactification of
`Z`: it contains the points `(j, z)`, and the points `(j, u)` with `u` in the class of some `q_k`,
`k ≠ j`. The isolated points `((0, z), …, (m - 1, z))` of `X ^ m` form a closed discrete set. In the
power `X ^ (m - 1)` some class `k` is allowed in every coordinate, and the block decomposition of
`β` gives the accumulation points.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal Filter Topology
open TopologyByExample.OpenProblems.PearlTopologyProceedings1

namespace TopologyByExample.OpenProblems.Resolved.FinitePowerDrop

variable {β : Cardinal.{0}} (S : Blocks β) (q : ℕ → Ultrafilter S.M) (m : ℕ) (Z : Type)

/-- The points `(j, z)` and `(j, u)` with `u` in the class of some `q k`, `k ≠ j`. -/
def carrier : Set (Fin m × Ultrafilter Z) :=
  {x | (∃ z, x.2 = pure z) ∨ ∃ k : Fin m, k ≠ x.1 ∧ S.HasKind (q k) x.2}

variable {Z m}

/-- The point `(j, z)` of the space. -/
def point (j : Fin m) (z : Z) : carrier S q m Z := ⟨(j, pure z), Or.inl ⟨z, rfl⟩⟩

theorem dense_range_point :
    Dense (range fun a : Fin m × Z ↦ point S q a.1 a.2) := by
  rw [dense_iff_inter_open]
  rintro _ ⟨W, hW, rfl⟩ ⟨⟨⟨j, u⟩, hx⟩, hxW⟩
  have h1 : {v | (j, v) ∈ W} ∈ 𝓝 u :=
    (hW.preimage (Continuous.prodMk_right j)).mem_nhds hxW
  obtain ⟨_, ⟨A, rfl⟩, hA, hAW⟩ := ultrafilterBasis_is_basis.mem_nhds_iff.1 h1
  obtain ⟨z, hz⟩ := u.nonempty_of_mem hA
  exact ⟨point S q j z, hAW (show A ∈ (pure z : Ultrafilter Z) from hz), (j, z), rfl⟩

theorem isOpen_singleton_point (j : Fin m) (z : Z) : IsOpen {point S q j z} := by
  have h1 : IsOpen (({j} : Set (Fin m)) ×ˢ {v : Ultrafilter Z | {z} ∈ v}) :=
    (isOpen_discrete _).prod (ultrafilter_isOpen_basic _)
  convert h1.preimage continuous_subtypeVal using 1
  ext ⟨⟨k, u⟩, hx⟩
  constructor
  · intro h
    have h1 : (k, u) = (j, pure z) := congrArg Subtype.val h
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj h1
    exact ⟨rfl, mem_singleton z⟩
  · rintro ⟨h, h'⟩
    refine Subtype.ext (Prod.ext h (Ultrafilter.coe_le_coe.1 ?_))
    exact (Filter.le_pure_iff).2 h'

theorem isOpen_fst (j : Fin m) : IsOpen {x : carrier S q m Z | x.val.1 = j} :=
  (isOpen_discrete {j}).preimage (continuous_fst.comp continuous_subtypeVal)

theorem isOpen_snd (A : Set Z) : IsOpen {x : carrier S q m Z | A ∈ x.val.2} :=
  (ultrafilter_isOpen_basic A).preimage (continuous_snd.comp continuous_subtypeVal)

theorem isOpen_fst_apply {n : ℕ} (r : Fin n) (j : Fin m) :
    IsOpen {y : Fin n → carrier S q m Z | (y r).val.1 = j} :=
  (isOpen_fst S q j).preimage (f := fun y : Fin n → carrier S q m Z ↦ y r) (continuous_apply r)

theorem isOpen_snd_apply {n : ℕ} (r : Fin n) (A : Set Z) :
    IsOpen {y : Fin n → carrier S q m Z | A ∈ (y r).val.2} :=
  (isOpen_snd S q A).preimage (f := fun y : Fin n → carrier S q m Z ↦ y r) (continuous_apply r)

variable {q}

/-- The full power is not pseudo-compact in the weakest sense. -/
theorem not_power (hq : ∀ i j, i ≠ j → ¬ Equivalent (q i) (q j)) {α : Cardinal.{0}} (hZ : #Z = α)
    (hm : 0 < m) : ¬ IsPseudoAlphaBetaCompact (Fin m → carrier S q m Z) α ℵ₀ := by
  intro h
  obtain ⟨x, hx⟩ := h Z (fun z ↦ {fun r ↦ point S q r z}) hZ fun z ↦
    ⟨by
      rw [← univ_pi_singleton]
      exact isOpen_set_pi finite_univ fun r _ ↦ isOpen_singleton_point S q r z,
    singleton_nonempty _⟩
  have key (W : Set (Fin m → carrier S q m Z)) (hW : IsOpen W) (hxW : x ∈ W)
      (h1 : {z | (fun r ↦ point S q r z) ∈ W}.Finite) : False := by
    refine absurd (hx W hW hxW) (not_le.2 ?_)
    simpa only [inter_singleton_nonempty] using h1.lt_aleph0
  have h1 (r) : (x r).val.1 = r := by
    by_contra hne
    refine key {y | (y r).val.1 = (x r).val.1}
      (isOpen_fst_apply S q r _) rfl ?_
    exact finite_empty.subset fun z h ↦ hne (Eq.symm h)
  have h2 (r s) : (x r).val.2 = (x s).val.2 := by
    refine Ultrafilter.coe_le_coe.1 fun A hA ↦ ?_
    by_contra hA'
    refine key ({y | A ∈ (y s).val.2} ∩ {y | Aᶜ ∈ (y r).val.2})
      ((isOpen_snd_apply S q s A).inter (isOpen_snd_apply S q r Aᶜ))
      ⟨hA, Ultrafilter.compl_mem_iff_notMem.2 hA'⟩ ?_
    exact finite_empty.subset fun z h ↦ h.2 h.1
  by_cases hp : ∃ r z, (x r).val.2 = pure z
  · obtain ⟨r, z, hz⟩ := hp
    refine key {y | {z} ∈ (y r).val.2} (isOpen_snd_apply S q r _)
      (show {z} ∈ (x r).val.2 by rw [hz]; exact mem_singleton z)
      ((finite_singleton z).subset fun w hw ↦ hw)
  · push Not at hp
    have h3 (r) : ∃ k : Fin m, k ≠ r ∧ S.HasKind (q k) (x r).val.2 := by
      rcases (x r).property with ⟨z, hz⟩ | ⟨k, hk, h⟩
      · exact absurd hz (hp r z)
      · exact ⟨k, h1 r ▸ hk, h⟩
    obtain ⟨k, -, hk⟩ := h3 ⟨0, hm⟩
    obtain ⟨l, hl, hl'⟩ := h3 k
    rw [h2 ⟨0, hm⟩ k] at hk
    exact hq _ _ (fun h ↦ hl (Fin.ext h.symm)) (hk.equivalent hl')

private theorem not_finite_large {D : Set S.P} {I : Set S.M} (h : S.Large D I) {Y : Type}
    [Finite Y] {f : S.P → Y} (hf : S.Simple f D I) : ∃ y, ∀ b ∈ D, f b = y := by
  have hI : #Y < #I := by
    rw [h.1]
    exact (lt_aleph0_of_finite Y).trans_le S.regular_index.aleph0_le
  rcases hf with hf | hf | ⟨g, hg, -⟩
  · exact hf
  · obtain ⟨i, hi⟩ : I.Nonempty := by
      rw [← nonempty_coe_sort, ← mk_ne_zero_iff, h.1]
      exact S.regular_index.pos.ne'
    have h1 : S.size i ≤ #Y := by
      rw [← h.2.2 i hi]
      exact mk_le_of_injective (f := fun b ↦ f b.val) fun b b' hbb ↦
        Subtype.ext (hf b.property.1 b'.property.1 hbb)
    exact absurd h1 (not_le.2 ((hI.trans_le (mk_set_le I)).trans (S.lt_size i)))
  · exact absurd (mk_le_of_injective (f := fun i : I ↦ g i.val) fun i i' h ↦
      Subtype.ext (hg i.property i'.property h)) (not_le.2 hI)

/-- Smaller powers are pseudo-`(β, β)`-compact. -/
theorem power (hu : ∀ i, Uniform (q i)) {n : ℕ} (hn : n < m) :
    IsPseudoAlphaBetaCompact (Fin n → carrier S q m Z) β β := by
  classical
  intro ι U hι hU
  obtain ⟨e⟩ : Nonempty (S.P ≃ ι) := Cardinal.eq.1 (S.mk_points.trans hι.symm)
  have hd : Dense ((univ : Set (Fin n)).pi fun _ ↦
      range fun a : Fin m × Z ↦ point S q a.1 a.2) :=
    dense_pi univ fun _ _ ↦ dense_range_point S q
  have h1 (b : S.P) : ∃ a : Fin n → Fin m × Z,
      (fun r ↦ point S q (a r).1 (a r).2) ∈ U (e b) := by
    obtain ⟨y, hyU, hy⟩ := hd.inter_open_nonempty _ (hU (e b)).1 (hU (e b)).2
    choose a ha using fun r ↦ hy r (mem_univ r)
    refine ⟨a, ?_⟩
    convert hyU using 1
    exact funext ha
  choose a ha using h1
  obtain ⟨D₁, -, I₁, -, hL₁, hs₁⟩ := S.large_univ.exists_simple fun b r ↦ (a b r).1
  obtain ⟨J, hJ⟩ := not_finite_large S hL₁ hs₁
  obtain ⟨D, hD, I, hI, hL, hs⟩ := hL₁.exists_forall_simple fun r b ↦ (a b r).2
  obtain ⟨k, hk⟩ : ∃ k : Fin m, ∀ r, k ≠ J r := by
    by_contra! hcon
    have h2 := Fintype.card_le_of_surjective J fun k ↦ (hcon k).imp fun _ h ↦ h.symm
    simp only [Fintype.card_fin] at h2
    omega
  obtain ⟨ε⟩ : Nonempty (S.M ≃ I) := Cardinal.eq.1 hL.1.symm
  let c : S.M → S.M := fun i ↦ (ε i).val
  have hc : Function.Injective c := Subtype.val_injective.comp ε.injective
  have hIq : I ∈ (q k).map c :=
    Ultrafilter.mem_map.2 (mem_of_superset univ_mem fun i _ ↦ (ε i).property)
  obtain ⟨p, hp, hDp, hpq⟩ := hL.exists_full hIq
  have hu' : Uniform (p.map S.π) := by
    rw [hpq]
    intro Q hQ
    refine le_antisymm (mk_set_le Q) ?_
    rw [← hu k _ (Ultrafilter.mem_map.1 hQ)]
    exact mk_le_of_injective (f := fun i ↦ ⟨c i.val, i.property⟩) fun i j h ↦
      Subtype.ext (hc (congrArg (fun x : Q ↦ x.val) h))
  have hkind (r) : (∃ z, p.map (fun b ↦ (a b r).2) = pure z) ∨
      S.HasKind (q k) (p.map fun b ↦ (a b r).2) := by
    rcases hs r with ⟨z, hz⟩ | h | ⟨g, hg, h⟩
    · left
      refine ⟨z, Ultrafilter.coe_le_coe.1 (Filter.le_pure_iff.2 ?_)⟩
      exact Ultrafilter.mem_map.2 (mem_of_superset hDp hz)
    · right; left
      exact ⟨p, D, _, hp, hDp, h, ⟨c, univ, univ_mem, hc.injOn, hpq⟩, rfl⟩
    · right; right
      refine ⟨univ, g ∘ c, univ_mem, fun i _ j _ hij ↦ hc (hg (ε i).property (ε j).property hij),
        ?_⟩
      rw [← Ultrafilter.map_map, ← hpq, Ultrafilter.map_map]
      refine Ultrafilter.coe_injective (Filter.map_congr ?_)
      exact mem_of_superset hDp h
  let y (r : Fin n) : carrier S q m Z :=
    ⟨(J r, p.map fun b ↦ (a b r).2), (hkind r).imp id fun h ↦ ⟨k, hk r, h⟩⟩
  have hlim : Tendsto (fun b r ↦ point S q (a b r).1 (a b r).2) p (𝓝 y) := by
    refine tendsto_pi_nhds.2 fun r ↦ tendsto_subtype_rng.2 (Tendsto.prodMk_nhds ?_ ?_)
    · refine tendsto_const_nhds.congr' ?_
      exact mem_of_superset hDp fun b hb ↦ (congrFun (hJ b (hD hb)) r).symm
    · exact (Ultrafilter.tendsto_pure_self (p.map fun b ↦ (a b r).2)).comp tendsto_map
  refine ⟨y, fun W hW hyW ↦ (hp.le_mk hu' (hlim (hW.mem_nhds hyW))).trans ?_⟩
  exact mk_le_of_injective (f := fun b ↦ ⟨e b.val, _, b.property, ha b.val⟩) fun b b' h ↦
    Subtype.ext (e.injective (congrArg Subtype.val h))

/-- **Contributed Problem C26.** For singular `β ≤ α` and `m ≥ 2` there is an infinite Tychonoff
space whose power `m - 1` is pseudo-`(β, β)`-compact, while its power `m` is not
pseudo-`(α, ℵ₀)`-compact. -/
theorem op3791 : PearlC26PseudoAlphaBetaCompactFinitePowerDrop := by
  intro α β m hω hβα hβ hm
  obtain ⟨S⟩ := exists_blocks hω hβ
  have : Infinite S.M := infinite_iff.2 S.regular_index.aleph0_le
  obtain ⟨q, hu, hq⟩ := exists_inequivalent (M := S.M)
  have hZ : #α.out = α := mk_out α
  have : Infinite α.out := infinite_iff.2 (hZ.symm ▸ hω.trans hβα)
  refine ⟨carrier S q m α.out, inferInstance, ?_, inferInstance, power S hu (by omega),
    not_power S hq hZ (by omega)⟩
  refine Infinite.of_injective (point S q ⟨0, by omega⟩) fun z w h ↦ ?_
  have h1 : (pure z : Ultrafilter α.out) = pure w := congrArg (fun x ↦ x.val.2) h
  have h2 : {w} ∈ (pure z : Ultrafilter α.out) := h1 ▸ mem_singleton w
  exact h2

end TopologyByExample.OpenProblems.Resolved.FinitePowerDrop

end
