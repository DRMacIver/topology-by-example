/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.IndependentSplitting.Uniform
public import TopologyByExample.Forcing.TowerAutomorphisms.Coding
public import TopologyByExample.Forcing.TowerAutomorphisms.Order
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.TowerAutomorphisms.Names

/-!
# Limits of promises along an ultrafilter

Let `β = μ + 1` and let `p_j` for `j < ω` be conditions in the extension by the stage `β` whose last
values have the same finite number of promises with levels below `β`. The sets named by these
promises have limits along an ultrafilter of the extension. The limits have names, which are
promises of level `μ`. So there is a finite set `E` of promises of level `μ` such that for each `n`
and almost all `j` each promise of `p_j` with level below `β` names a set with the same numbers
below `n` as a member of `E`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tower

open TransitiveModel IndependentSplitting

variable {D : Code.{u}} {N : CTM.{u}} {B : Book N} {K : Set ZFSet.{u}} {β η μ A U f : ZFSet.{u}}

/-- The function `g` on `J` lists the promises of `q` at the coordinate `η` with levels in `β`. -/
@[expose] def Lists (D : Code.{u}) (η β : ZFSet.{u}) (J : ℕ) (q g : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc (zfNat J) (ZFSet.sUnion D.X) g ∧ ∀ x ∈ ZFSet.sUnion D.X,
    (∃ l ∈ zfNat.{u} J, ZFSet.pair l x ∈ g) ↔ x ∈ low (D.pr η (apply q η)) β

/-- Finitely many members of an ultrafilter contain a common member of it. -/
theorem _root_.TopologyByExample.IndependentSplitting.IsUltrafilterIn.exists_subset
    {V : Set ZFSet.{u}} [TransitiveModel V] (hU : IsUltrafilterIn V U) {ι : Type*} {S : Set ι}
    (hS : S.Finite) {Y : ι → ZFSet.{u}} (h : ∀ s ∈ S, Y s ∈ U) :
    ∃ X ∈ U, ∀ s ∈ S, X ⊆ Y s := by
  induction S, hS using Set.Finite.induction_on with
  | empty =>
    have hω : ZFSet.omega.{u} ∈ V := omega_mem
    rcases hU.ultra _ hω fun _ h ↦ h with h | h
    · exact ⟨_, h, fun _ h ↦ h.elim⟩
    · obtain ⟨j, -, -, hj⟩ := hU.often _ h ∅ ZFSet.omega_zero
      exact ((ZFSet.mem_sdiff.mp hj).2 (ZFSet.mem_sdiff.mp hj).1).elim
  | @insert a S _ _ ih =>
    obtain ⟨X, hX, h1⟩ := ih fun s hs ↦ h s (.inr hs)
    refine ⟨_, hU.inter X hX _ (h a (.inl rfl)), fun s hs x hx ↦ ?_⟩
    obtain ⟨h2, h3⟩ := ZFSet.mem_inter.mp hx
    rcases hs with rfl | hs
    exacts [h3, h1 s hs h2]

/-- Sequences of sets of natural numbers have limits along an ultrafilter. -/
private theorem exists_limits {V : Set ZFSet.{u}} [TransitiveModel V] (hU : IsUltrafilterIn V U)
    {R : ZFSet.{u}} (hR : R ∈ V) : ∃ C : ℕ → ZFSet.{u}, (∀ l, C l ∈ V) ∧ ∀ J n : ℕ,
      ∃ s ∈ U, ∀ j ∈ s, ∀ l < J, ∀ i < n, (zfNat i ∈ C l ↔
        ZFSet.pair (zfNat l) (ZFSet.pair j (zfNat i)) ∈ R) := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hUV := hU.mem
  let S (l i : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun j ↦ ZFSet.pair l (ZFSet.pair j i) ∈ R) ZFSet.omega
  have hS {l i : ZFSet.{u}} (hl : l ∈ ZFSet.omega) (hi : i ∈ ZFSet.omega) : S l i ∈ V := by
    have hlV := trans hω hl
    have hiV := trans hω hi
    exact sep_mem_of_definable (by zfdef) hω
  have hSU {l i : ZFSet.{u}} (hl : l ∈ ZFSet.omega) (hi : i ∈ ZFSet.omega) : S l i ∈ U ↔
      ∃ s ∈ U, ∀ j ∈ ZFSet.omega, j ∈ s → ZFSet.pair l (ZFSet.pair j i) ∈ R := by
    refine ⟨fun h ↦ ⟨_, h, fun j _ hj ↦ (ZFSet.mem_sep.mp hj).2⟩, fun ⟨s, hs, h⟩ ↦ ?_⟩
    rcases hU.ultra _ (hS hl hi) ZFSet.sep_subset with h' | h'
    · exact h'
    · obtain ⟨j, hj, -, h1⟩ := hU.often _ (hU.inter _ hs _ h') ∅ ZFSet.omega_zero
      obtain ⟨h1, h2⟩ := ZFSet.mem_inter.mp h1
      exact ((ZFSet.mem_sdiff.mp h2).2 (ZFSet.mem_sep.mpr ⟨hj, h j hj h1⟩)).elim
  let C (l : ℕ) : ZFSet.{u} := ZFSet.sep (fun i ↦ ∃ s ∈ U, ∀ j ∈ ZFSet.omega, j ∈ s →
    ZFSet.pair (zfNat l) (ZFSet.pair j i) ∈ R) ZFSet.omega
  have hC (l i : ℕ) : zfNat i ∈ C l ↔ S (zfNat l) (zfNat i) ∈ U := by
    rw [hSU (zfNat_mem_omega l) (zfNat_mem_omega i), ZFSet.mem_sep,
      and_iff_right (zfNat_mem_omega i)]
  refine ⟨C, fun l ↦ ?_, fun J n ↦ ?_⟩
  · have hlV := trans hω (zfNat_mem_omega.{u} l)
    exact sep_mem_of_definable (by zfdef) hω
  classical
  obtain ⟨s, hs, h⟩ := hU.exists_subset (S := {l | l < J} ×ˢ {i | i < n})
    ((Set.finite_lt_nat J).prod (Set.finite_lt_nat n))
    (Y := fun x ↦ if zfNat x.2 ∈ C x.1 then S (zfNat x.1) (zfNat x.2) else
      ZFSet.omega \ S (zfNat x.1) (zfNat x.2)) (by
        rintro ⟨l, i⟩ -
        dsimp only
        split_ifs with h
        · exact (hC l i).mp h
        · exact (hU.ultra _ (hS (zfNat_mem_omega l) (zfNat_mem_omega i))
            ZFSet.sep_subset).resolve_left fun h' ↦ h ((hC l i).mpr h'))
  refine ⟨s, hs, fun j hj l hl i hi ↦ ?_⟩
  have h1 := h (l, i) ⟨hl, hi⟩ hj
  split_ifs at h1 with h2
  · exact iff_of_true h2 (ZFSet.mem_sep.mp h1).2
  · obtain ⟨h3, h4⟩ := ZFSet.mem_sdiff.mp h1
    exact iff_of_false h2 fun h5 ↦ h4 (ZFSet.mem_sep.mpr ⟨h3, h5⟩)

/-- Finitely many names give a set of promises. -/
private theorem exists_promise_set {V : Set ZFSet.{u}} [TransitiveModel V] (ok : D.Ok V)
    (hF : D.Full V) (hμ : μ ∈ aleph2In V) {ν : ℕ → ZFSet.{u}}
    (hν : ∀ l, ν l ∈ cntSubsetsIn V (ZFSet.prod ZFSet.omega (fsDomain V (insert μ μ)))) (J : ℕ) :
    ∃ E ∈ D.X, ∀ x, x ∈ E ↔ ∃ l < J, x = ZFSet.pair μ (ν l) := by
  induction J with
  | zero => exact ⟨∅, ok.empty, fun x ↦ iff_of_false (ZFSet.notMem_empty x) (by simp)⟩
  | succ J ih =>
    obtain ⟨E, hE, h⟩ := ih
    refine ⟨_, ok.union E hE _ (hF μ hμ _ (hν J)), fun x ↦ ?_⟩
    rw [ZFSet.mem_union, h, ZFSet.mem_singleton]
    constructor
    · rintro (⟨l, hl, rfl⟩ | rfl)
      exacts [⟨l, by omega, rfl⟩, ⟨J, by omega, rfl⟩]
    · rintro ⟨l, hl, rfl⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp hl with h | rfl
      exacts [.inl ⟨l, h, rfl⟩, .inr rfl]

/-- The limits of the promises with levels below `β` of a sequence of conditions. -/
theorem exists_limit_promises (ok : D.Ok N.carrier) (hF : D.Full N.carrier) (hβ : B.Index β)
    (hβ0 : β = ∅ ∨ ∃ μ ∈ aleph2In N.carrier, β = insert μ μ) (hK : IsGeneric (B.poset hβ) K)
    (hU : IsUltrafilterIn (N.extend _ hK).carrier U) (hA : A ∈ N.carrier)
    (hη : η ∈ aleph2In N.carrier) (hAd : A ⊆ fsDomain N.carrier (insert η η))
    (hAη : ∀ q ∈ A, η ∈ dom q) {J : ℕ} (hAJ : ∀ q ∈ A, ∃ g ∈ N.carrier, Lists D η β J q g)
    (hf : f ∈ (N.extend _ hK).carrier) (hff : ZFSet.IsFunc ZFSet.omega A f) :
    ∃ E ∈ D.X, (∀ ζ ν, ZFSet.pair ζ ν ∈ E → β = insert ζ ζ) ∧ ∀ n : ℕ, ∃ s ∈ U, ∀ j ∈ s,
      j ∈ ZFSet.omega → ∀ ζ ν, ZFSet.pair ζ ν ∈ low (D.pr η (apply (apply f j) η)) β →
        ∃ ζ' ν', ZFSet.pair ζ' ν' ∈ E ∧ ∀ i < n, i ∈ ev K ν' ↔ i ∈ ev K ν := by
  rcases hβ0 with rfl | ⟨μ, hμ, rfl⟩
  · obtain ⟨s, hs, -⟩ := hU.exists_subset (S := (∅ : Set ℕ)) Set.finite_empty (Y := fun _ ↦ ∅)
      fun _ h ↦ h.elim
    exact ⟨∅, ok.empty, fun ζ ν h ↦ (ZFSet.notMem_empty _ h).elim, fun n ↦ ⟨s, hs,
      fun j _ _ ζ ν h ↦ (ZFSet.notMem_empty _ (pair_mem_low.mp h).2).elim⟩⟩
  have hNV : N.carrier ⊆ (N.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hω : ZFSet.omega.{u} ∈ N.carrier := omega_mem
  have hωV := hNV hω
  have hXU := sUnion_mem ok.X_mem
  have hXV := hNV hXU
  have hO : aleph1In N.carrier ∈ N.carrier := aleph1In_mem
  have hOV := hNV hO
  have hEV := hNV ok.E_mem
  have hηN := trans aleph2In_mem hη
  have hηV := hNV hηN
  have hAV := hNV hA
  have hβN := B.index_mem hβ
  have hβV := hNV hβN
  have hJN : zfNat.{u} J ∈ N.carrier := trans hω (zfNat_mem_omega J)
  have hJV := hNV hJN
  have hGs := funsIn_mem hJN hXU
  have hGsV := hNV hGs
  let β := insert μ μ
  let P (q x : ZFSet.{u}) : Prop := (∃ a ∈ aleph1In N.carrier, ZFSet.pair η a ∈ q ∧
    ZFSet.pair η (ZFSet.pair a x) ∈ D.E) ∧ ∃ ζ ∈ β, ∃ ν ∈ (N.extend _ hK).carrier,
      x = ZFSet.pair ζ ν
  have hP {q x : ZFSet.{u}} (hq : q ∈ A) (hx : x ∈ ZFSet.sUnion D.X) :
      P q x ↔ x ∈ low (D.pr η (apply q η)) β := by
    obtain ⟨hqf, -, -, ha⟩ := cond_spec (B.index_succ hη) (hAd hq)
    have ha := ha η (hAη q hq)
    have h1 : (∃ a ∈ aleph1In N.carrier, ZFSet.pair η a ∈ q ∧
        ZFSet.pair η (ZFSet.pair a x) ∈ D.E) ↔ x ∈ D.pr η (apply q η) := by
      refine Iff.trans ⟨fun ⟨a, _, h1, h2⟩ ↦ ⟨hx, ?_⟩, fun h ↦ ⟨_, ha.1, ha.2, h.2⟩⟩
        ZFSet.mem_sep.symm
      rwa [apply_eq_of_mem hqf h1]
    refine (and_congr h1 ⟨fun ⟨ζ, h1, ν, _, h2⟩ ↦ ⟨ζ, h1, ν, h2⟩,
      fun ⟨ζ, h1, ν, h2⟩ ↦ ⟨ζ, h1, ν, ?_, h2⟩⟩).trans ZFSet.mem_sep.symm
    · subst h2
      exact trans (trans (trans hXV hx) (show {ζ, ν} ∈ ZFSet.pair ζ ν by simp [ZFSet.pair]))
        (show ν ∈ ({ζ, ν} : ZFSet.{u}) by simp)
  have hβV' : β ∈ (N.extend _ hK).carrier := hβV
  have hfF := isFunction_of_isFunc hff
  have hfp {j : ZFSet.{u}} (hj : j ∈ ZFSet.omega) : ZFSet.pair j (apply f j) ∈ f :=
    pair_apply_mem hfF ((dom_eq_of_isFunc hff).symm ▸ hj)
  have hfA {j : ZFSet.{u}} (hj : j ∈ ZFSet.omega) : apply f j ∈ A := apply_mem_codomain hff hj
  -- choose the lists of promises
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable hωV hGsV
    (P := fun j g ↦ ∃ q ∈ A, ZFSet.pair j q ∈ f ∧ ∀ x ∈ ZFSet.sUnion D.X,
      (∃ l ∈ zfNat.{u} J, ZFSet.pair l x ∈ g) ↔ P q x) (by simp only [P]; zfdef) fun j hj ↦ by
      obtain ⟨g, hg, h1, h2⟩ := hAJ _ (hfA hj)
      exact ⟨g, (mem_funsIn hJN hXU).mpr ⟨hg, h1⟩, _, hfA hj, hfp hj, fun x hx ↦
        (h2 x hx).trans (hP (hfA hj) hx).symm⟩
  have hgF := isFunction_of_isFunc hgf
  have hgp {j : ZFSet.{u}} (hj : j ∈ ZFSet.omega) : ZFSet.pair j (apply g j) ∈ g :=
    pair_apply_mem hgF ((dom_eq_of_isFunc hgf).symm ▸ hj)
  have hgG {j : ZFSet.{u}} (hj : j ∈ ZFSet.omega) :=
    ((mem_funsIn hJN hXU).mp (apply_mem_codomain hgf hj)).2
  have hS : genericSet (B.poset hβ) K ∈ (N.extend _ hK).carrier :=
    genericSet_mem_genericExtension _ hK.toIsFilter
  -- the sets named by the promises
  let R := ZFSet.sep (fun y ↦ ∃ l ∈ zfNat.{u} J, ∃ j ∈ ZFSet.omega.{u}, ∃ i ∈ ZFSet.omega.{u},
    y = ZFSet.pair l (ZFSet.pair j i) ∧ ∃ h ∈ funsIn N.carrier (zfNat J) (ZFSet.sUnion D.X),
      ZFSet.pair j h ∈ g ∧ ∃ x ∈ ZFSet.sUnion D.X, ZFSet.pair l x ∈ h ∧
        ∃ ζ ∈ (N.extend _ hK).carrier, ∃ ν ∈ (N.extend _ hK).carrier, x = ZFSet.pair ζ ν ∧
          ∃ t ∈ genericSet (B.poset hβ) K, ZFSet.pair i t ∈ ν)
      (ZFSet.prod (zfNat J) (ZFSet.prod ZFSet.omega ZFSet.omega))
  have hR : R ∈ (N.extend _ hK).carrier :=
    sep_mem_of_definable (by zfdef) (prod_mem hJV (prod_mem hωV hωV))
  have hRm {l i : ℕ} {j ζ ν : ZFSet.{u}} (hl : l < J) (hj : j ∈ ZFSet.omega)
      (hx : ZFSet.pair (zfNat l) (ZFSet.pair ζ ν) ∈ apply g j) :
      ZFSet.pair (zfNat l) (ZFSet.pair j (zfNat i)) ∈ R ↔ i ∈ ev K ν := by
    have hlJ := zfNat_mem_iff.{u}.mpr hl
    have hxU := (ZFSet.pair_mem_prod.mp ((hgG hj).1 hx)).2
    have hxV := trans (trans hXV hxU) (show {ζ, ν} ∈ ZFSet.pair ζ ν by simp [ZFSet.pair])
    refine ZFSet.mem_sep.trans ⟨?_, fun ⟨t, ht, h⟩ ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hlJ,
      ZFSet.pair_mem_prod.mpr ⟨hj, zfNat_mem_omega i⟩⟩, _, hlJ, j, hj, _, zfNat_mem_omega i, rfl,
        _, apply_mem_codomain hgf hj, hgp hj, _, hxU, hx, ζ, trans hxV (by simp), ν,
          trans hxV (by simp), rfl, t, (mem_genericSet hK.subset).mpr ht, h⟩⟩
    rintro ⟨-, l', -, j', -, i', -, he, h, -, hh, x, -, hx', ζ', -, ν', -, rfl, t, ht, h3⟩
    obtain ⟨h4, he⟩ := ZFSet.pair_inj.mp he
    obtain ⟨h5, h6⟩ := ZFSet.pair_inj.mp he
    subst h4 h5 h6
    obtain rfl := apply_eq_of_mem hgF hh
    obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp ((isFunction_of_isFunc (hgG hj)).2 _ _ _ hx hx')
    exact ⟨t, (mem_genericSet hK.subset).mp ht, h3⟩
  obtain ⟨C, hC, hlim⟩ := exists_limits hU hR
  choose ν hν hνe using fun l ↦ exists_name hβ hK (hC l)
  obtain ⟨E, hE, hEm⟩ := exists_promise_set ok hF hμ hν J
  refine ⟨E, hE, fun ζ ν' h ↦ ?_, fun n ↦ ?_⟩
  · obtain ⟨l, -, he⟩ := (hEm _).mp h
    rw [(ZFSet.pair_inj.mp he).1]
  obtain ⟨s, hs, h⟩ := hlim J n
  refine ⟨s, hs, fun j hjs hj ζ ν' hx ↦ ?_⟩
  obtain ⟨q, hq, hjq, h1⟩ := hgs j hj
  obtain rfl := apply_eq_of_mem hfF hjq
  have hxU := (ZFSet.mem_sep.mp (low_subset hx)).1
  obtain ⟨l, hl, hlx⟩ := (h1 _ hxU).mpr ((hP hq hxU).mpr hx)
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega J) hl)
  have hl := zfNat_mem_iff.mp hl
  exact ⟨μ, ν l, (hEm _).mpr ⟨l, hl, rfl⟩, fun i hi ↦
    (hνe l i).trans ((h j hjs l hl i hi).trans (hRm hl hj hlx))⟩

end TopologyByExample.Forcing.Tower
