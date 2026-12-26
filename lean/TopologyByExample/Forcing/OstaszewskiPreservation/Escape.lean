/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
public import TopologyByExample.Forcing.OstaszewskiModels.Runs
public import TopologyByExample.Forcing.SubOstaszewski.Internal
import Mathlib.Data.Set.Finite.Lattice
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.OstaszewskiModels.Ground
import TopologyByExample.Forcing.OstaszewskiModels.Width
import TopologyByExample.Forcing.PPoint.Recursion
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b

/-!
# Finite sets escaping from compact sets

Let a dense system of neighbourhoods be given on `ω₁`. We regard `ω₁` as a locally compact space.
For each `γ < ω₁` let a finite set `F γ` of points above `γ` be given, and for each `β < ω₁` a
compact set `V β`. Then `F γ` is disjoint from `V β` for some `γ` and uncountably many `β`.

Suppose not, and let the size of the sets be bounded by `k + 1`. Choose a point `x γ` in `F γ`. As
the system is dense, countably many of the points `x γ` are contained in no compact set. So for some
ultrafilter on these indices the points `x γ` converge to infinity. The finite limits of the
other points form a set of at most `k` points, which again meets all but countably many `V β`. After
finitely many steps we get an empty set with this property.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel NeighbourhoodSystem Runs CanjarIteration Set

variable {N : Set ZFSet.{u}} [TransitiveModel N] {T : ZFSet.{u}}

namespace IsDenseSystemIn

variable (h : IsDenseSystemIn N T)

include h

private theorem mem_sys {a b : Ordinal.{u}} (ha : a.toZFSet ∈ aleph1In N) (n : ℕ) :
    b ∈ sys T a n ↔ Nb T a.toZFSet (zfNat n) b.toZFSet :=
  ⟨fun hb ↦ hb.elim (fun he ↦ he ▸ h.2.1 _ ha _ (zfNat_mem_omega n)) id, .inr⟩

theorem nb_mem {a n b : ZFSet.{u}} (hb : Nb T a n b) : a ∈ aleph1In N ∧ b ∈ aleph1In N := by
  obtain ⟨r, -, har, hnb⟩ := hb
  obtain ⟨ha, hr⟩ := ZFSet.pair_mem_prod.mp (h.1.1 har)
  exact ⟨ha, (ZFSet.pair_mem_prod.mp ((mem_powersetIn (prod_mem omega_mem aleph1In_mem)).mp
    hr |>.2 hnb)).2⟩

theorem nb_le {a n b : ZFSet.{u}} (hn : n ∈ ZFSet.omega) (hb : Nb T a n b) : b = a ∨ b ∈ a := by
  obtain ⟨ha, hb'⟩ := h.nb_mem hb
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  have hWo := isOrdinal_aleph1In (M := N)
  obtain ⟨a, -, rfl⟩ := exists_toZFSet_eq (hWo.toZFSet_rank_eq.symm ▸ ha)
  obtain ⟨b, -, rfl⟩ := exists_toZFSet_eq (hWo.toZFSet_rank_eq.symm ▸ hb')
  rcases ((h.2.2.1 a).le (.inr hb)).eq_or_lt with rfl | hlt
  exacts [.inl rfl, .inr (Ordinal.toZFSet_mem_toZFSet_iff.mpr hlt)]

theorem nb_anti {a b : ZFSet.{u}} {m n : ℕ} (hmn : m ≤ n) (hb : Nb T a (zfNat n) b) :
    Nb T a (zfNat m) b := by
  obtain ⟨ha, hb'⟩ := h.nb_mem hb
  have hWo := isOrdinal_aleph1In (M := N)
  obtain ⟨a, -, rfl⟩ := exists_toZFSet_eq (hWo.toZFSet_rank_eq.symm ▸ ha)
  obtain ⟨b, -, rfl⟩ := exists_toZFSet_eq (hWo.toZFSet_rank_eq.symm ▸ hb')
  exact (h.mem_sys ha m).mp ((h.2.2.1 a).anti hmn (.inr hb))

/-- Different points have disjoint neighbourhoods. -/
theorem nb_separate {a b : ZFSet.{u}} (ha : a ∈ aleph1In N) (hb : b ∈ aleph1In N) (hab : a ≠ b) :
    ∃ n : ℕ, ∀ x, Nb T a (zfNat n) x → ¬ Nb T b (zfNat n) x := by
  have hWo := isOrdinal_aleph1In (M := N)
  have key {a b : ZFSet.{u}} (ha : a ∈ aleph1In N) (hb : b ∈ aleph1In N) (hab : b ∈ a) :
      ∃ n : ℕ, ∀ x, Nb T a (zfNat n) x → ¬ Nb T b (zfNat n) x := by
    obtain ⟨a, -, rfl⟩ := exists_toZFSet_eq (hWo.toZFSet_rank_eq.symm ▸ ha)
    obtain ⟨b, -, rfl⟩ := exists_toZFSet_eq (hWo.toZFSet_rank_eq.symm ▸ hb)
    obtain ⟨n, hn⟩ := (h.2.2.1 a).disjoint (Ordinal.toZFSet_mem_toZFSet_iff.mp hab)
    refine ⟨n, fun x hx hx' ↦ ?_⟩
    obtain ⟨x, -, rfl⟩ := exists_toZFSet_eq (hWo.toZFSet_rank_eq.symm ▸ (h.nb_mem hx).2)
    exact disjoint_left.mp hn (.inr hx) (.inr hx')
  rcases (hWo.mem ha).mem_trichotomous (hWo.mem hb) with h' | h' | h'
  · obtain ⟨n, hn⟩ := key hb ha h'
    exact ⟨n, fun x hx hx' ↦ hn x hx' hx⟩
  · exact (hab h').elim
  · exact key ha hb h'

end IsDenseSystemIn

/-- The set `K` of countable ordinals is compact. -/
@[expose] def Cpt (N : Set ZFSet.{u}) [TransitiveModel N] (T : ZFSet.{u}) (K : Set ZFSet.{u}) :
    Prop :=
  (∀ x ∈ K, x ∈ aleph1In N) ∧ ∀ φ : ZFSet.{u} → ℕ, ∃ Z ⊆ K, Z.Finite ∧
    ∀ x ∈ K, ∃ z ∈ Z, Nb T z (zfNat (φ z)) x

namespace IsDenseSystemIn

variable (h : IsDenseSystemIn N T)

include h

theorem cpt_nb {a : ZFSet.{u}} (ha : a ∈ aleph1In N) (n : ℕ) :
    Cpt N T {x | Nb T a (zfNat n) x} := by
  refine ⟨fun x hx ↦ (h.nb_mem hx).2, fun φ ↦ ?_⟩
  have hWo := isOrdinal_aleph1In (M := N)
  obtain ⟨a, -, rfl⟩ := exists_toZFSet_eq (hWo.toZFSet_rank_eq.symm ▸ ha)
  let _ := topology (sys T) h.2.2.1
  obtain ⟨t, htK, ht⟩ := (h.2.2.1.isCompact a n).elim_nhds_subcover
    (fun b ↦ sys T b (φ b.toZFSet)) fun b _ ↦ (h.2.2.1.hasBasis b).mem_of_mem trivial
  refine ⟨Ordinal.toZFSet '' t, ?_, t.finite_toSet.image _, fun x hx ↦ ?_⟩
  · rintro _ ⟨b, hb, rfl⟩
    exact (h.mem_sys ha n).mp (htK b hb)
  · obtain ⟨x, -, rfl⟩ := exists_toZFSet_eq (hWo.toZFSet_rank_eq.symm ▸ (h.nb_mem hx).2)
    obtain ⟨b, hb, hxb⟩ := mem_iUnion₂.mp (ht (.inr hx))
    exact ⟨_, ⟨b, hb, rfl⟩,
      (h.mem_sys (h.nb_mem ((h.mem_sys ha n).mp (htK b hb))).2 _).mp hxb⟩

omit h in
theorem _root_.TopologyByExample.Forcing.SubOstaszewski.Cpt.biUnion {ι : Type*} {t : Set ι}
    (ht : t.Finite) {K : ι → Set ZFSet.{u}} (hK : ∀ i ∈ t, Cpt N T (K i)) :
    Cpt N T (⋃ i ∈ t, K i) := by
  refine ⟨fun x hx ↦ ?_, fun φ ↦ ?_⟩
  · obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp hx
    exact (hK i hi).1 x hx
  · choose! Z hZ hf hZK using fun i hi ↦ (hK i hi).2 φ
    refine ⟨⋃ i ∈ t, Z i, iUnion₂_mono hZ, ht.biUnion hf, fun x hx ↦ ?_⟩
    obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp hx
    obtain ⟨z, hz, hxz⟩ := hZK i hi x hx
    exact ⟨z, mem_iUnion₂.mpr ⟨i, hi, hz⟩, hxz⟩

/-- Compact sets are closed. -/
theorem exists_nb_disjoint {K : Set ZFSet.{u}} (hK : Cpt N T K) {a : ZFSet.{u}}
    (ha : a ∈ aleph1In N) (haK : a ∉ K) : ∃ n : ℕ, ∀ x ∈ K, ¬ Nb T a (zfNat n) x := by
  choose! φ hφ using fun z (hz : z ∈ K) ↦ h.nb_separate ha (hK.1 z hz) fun he ↦ haK (he ▸ hz)
  obtain ⟨Z, hZ, hZf, hc⟩ := hK.2 φ
  obtain ⟨n, hn⟩ := (hZf.image φ).bddAbove
  refine ⟨n, fun x hx hax ↦ ?_⟩
  obtain ⟨z, hz, hzx⟩ := hc x hx
  exact hφ z (hZ hz) x (h.nb_anti (hn ⟨z, hz, rfl⟩) hax) hzx

end IsDenseSystemIn

/-- The point `x` belongs to one of the sets with an index in `s`. -/
@[expose] def Cov (N : Set ZFSet.{u}) [TransitiveModel N] (T s x : ZFSet.{u}) : Prop :=
  ∃ a ∈ aleph1In N, ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair a n ∈ s ∧ Nb T a n x

namespace IsDenseSystemIn

variable (h : IsDenseSystemIn N T)

include h

theorem cpt_cov {s : ZFSet.{u}} (hs : {p | p ∈ s}.Finite) : Cpt N T {x | Cov N T s x} := by
  have he : {x | Cov N T s x} = ⋃ p ∈ {p | p ∈ s ∧ ∃ a ∈ aleph1In N, ∃ n : ℕ,
      p = ZFSet.pair a (zfNat n)}, {x | ∃ a ∈ aleph1In N, ∃ n : ℕ, p = ZFSet.pair a (zfNat n) ∧
        Nb T a (zfNat n) x} := by
    ext x
    simp only [mem_iUnion₂, mem_ofPred_eq]
    constructor
    · rintro ⟨a, ha, n, hn, hp, hx⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      exact ⟨_, ⟨hp, a, ha, n, rfl⟩, a, ha, n, rfl, hx⟩
    · rintro ⟨p, ⟨hp, -⟩, a, ha, n, rfl, hx⟩
      exact ⟨a, ha, _, zfNat_mem_omega n, hp, hx⟩
  rw [he]
  have hf : {p | p ∈ s ∧ ∃ a ∈ aleph1In N, ∃ n : ℕ, p = ZFSet.pair a (zfNat n)}.Finite :=
    hs.subset fun p hp ↦ hp.1
  refine .biUnion hf fun p ⟨_, a, ha, n, hp⟩ ↦ ?_
  convert h.cpt_nb ha n using 1
  ext x
  constructor
  · rintro ⟨a', ha', n', hp', hx⟩
    obtain ⟨rfl, hn⟩ := ZFSet.pair_inj.mp (hp.symm.trans hp')
    exact hn ▸ hx
  · exact fun hx ↦ ⟨a, ha, n, hp, hx⟩

end IsDenseSystemIn

/-- A compact set is covered by a finite set of indices. -/
theorem Cpt.exists_cov {K : Set ZFSet.{u}} (hK : Cpt N T K) :
    ∃ s ∈ b3FinSubsetsIn N (ZFSet.prod (aleph1In N) ZFSet.omega), ∀ x ∈ K, Cov N T s x := by
  have hE := isFins_b3FinSubsetsIn (prod_mem (aleph1In_mem (M := N)) omega_mem)
  obtain ⟨Z, hZ, hZf, hc⟩ := hK.2 fun _ ↦ 0
  obtain ⟨s, hs, hsm⟩ := hE.exists_eq (hZf.image fun z ↦ ZFSet.pair z (zfNat 0)) (by
    rintro _ ⟨z, hz, rfl⟩
    exact ZFSet.pair_mem_prod.mpr ⟨hK.1 z (hZ hz), zfNat_mem_omega 0⟩)
  refine ⟨s, hs, fun x hx ↦ ?_⟩
  obtain ⟨z, hz, hzx⟩ := hc x hx
  exact ⟨z, hK.1 z (hZ hz), _, zfNat_mem_omega 0, (hsm _).mpr ⟨z, hz, rfl⟩, hzx⟩

/-- A finite set of countable ordinals has a countable bound. -/
theorem exists_finite_bound {F : Set ZFSet.{u}} (hF : F.Finite) (hW : ∀ x ∈ F, x ∈ aleph1In N) :
    ∃ b ∈ aleph1In N, ∀ x ∈ F, x ∈ b := by
  have hWo := isOrdinal_aleph1In (M := N)
  induction F, hF using Set.Finite.induction_on with
  | empty => exact ⟨∅, omega_subset_aleph1In ZFSet.omega_zero, fun _ h ↦ h.elim⟩
  | @insert a F _ _ ih =>
    obtain ⟨b, hb, h⟩ := ih fun x hx ↦ hW x (.inr hx)
    have ha := hW a (.inl rfl)
    rcases (hWo.mem ha).mem_trichotomous (hWo.mem hb) with h' | rfl | h'
    · exact ⟨b, hb, fun x hx ↦ hx.elim (· ▸ h') (h x)⟩
    · exact ⟨_, isLimitOrdinal_aleph1In.2.2 _ ha, fun x hx ↦ ZFSet.mem_insert_iff.mpr
        (hx.imp id (h x))⟩
    · exact ⟨_, isLimitOrdinal_aleph1In.2.2 _ ha, fun x hx ↦ ZFSet.mem_insert_iff.mpr
        (hx.imp id fun hx ↦ (hWo.mem ha).isTransitive.mem_trans (h x hx) h')⟩

/-- **Countably many points escape from all compact sets.** -/
theorem IsDenseSystemIn.exists_escape (h : IsDenseSystemIn N T) (hTN : T ∈ N) {f : ZFSet.{u}}
    (hf : f ∈ N) (hff : ZFSet.IsFunc (aleph1In N) (aleph1In N) f)
    (hle : ∀ α ∈ aleph1In N, apply f α ∉ α) {γ : ZFSet.{u}} (hγ : γ ∈ aleph1In N) :
    ∃ δ ∈ aleph1In N, ∀ s ∈ b3FinSubsetsIn N (ZFSet.prod (aleph1In N) ZFSet.omega),
      ∃ α ∈ δ, α ∉ γ ∧ ¬ Cov N T s (apply f α) := by
  by_contra! hno
  have hW := aleph1In_mem (M := N)
  have hWo := isOrdinal_aleph1In (M := N)
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hγN := trans hW hγ
  have hEN := b3FinSubsetsIn_mem (prod_mem hW hw)
  have hE := isFins_b3FinSubsetsIn (prod_mem hW hw)
  have hTr := ran_mem hTN
  have hfi := isFunction_of_isFunc hff
  have hfp {α : ZFSet.{u}} (hα : α ∈ aleph1In N) : ZFSet.pair α (apply f α) ∈ f :=
    pair_apply_mem hfi ((dom_eq_of_isFunc hff).symm ▸ hα)
  have hs {c : ZFSet.{u}} (hc : c ∈ aleph1In N) : insert c c ∈ aleph1In N :=
    isLimitOrdinal_aleph1In.2.2 c hc
  -- the points up to `z` are in a compact set, and `g z` is a later point outside
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable (M := N) (P := fun z a ↦ z ∈ a ∧
      ∃ s ∈ b3FinSubsetsIn N (ZFSet.prod (aleph1In N) ZFSet.omega),
        (∀ α ∈ aleph1In N, (α ∈ z ∨ α = z) → α ∉ γ → ∀ x ∈ aleph1In N, ZFSet.pair α x ∈ f →
          Cov N T s x) ∧ ¬ Cov N T s a) hW hW
      (by unfold Definable2 Cov Nb; definable_terms) fun z hz ↦ by
    obtain ⟨s, hsE, hsz⟩ := hno _ (hs hz)
    obtain ⟨b, hb, hbs⟩ := exists_finite_bound (N := N) (F := insert z {a | ∃ n ∈ ZFSet.omega.{u},
        a ∈ aleph1In N ∧ ZFSet.pair a n ∈ s}) (.insert _ (by
          refine (((hE s).mp hsE).2.image fun p ↦ Classical.epsilon fun a ↦
            ∃ n, p = ZFSet.pair a n).subset ?_
          rintro a ⟨n, -, -, ha⟩
          refine ⟨_, ha, ?_⟩
          obtain ⟨m, hm⟩ := Classical.epsilon_spec
            (p := fun a' ↦ ∃ m, ZFSet.pair a n = ZFSet.pair a' m) ⟨a, n, rfl⟩
          exact (ZFSet.pair_inj.mp hm).1.symm)) (by
          rintro x (rfl | ⟨n, -, hx, -⟩)
          exacts [hz, hx])
    refine ⟨b, hb, hbs z (.inl rfl), s, hsE, fun α hα hαz hαγ x _ hx ↦ ?_, ?_⟩
    · rw [← apply_eq_of_mem hfi hx]
      exact hsz α (ZFSet.mem_insert_iff.mpr hαz.symm) hαγ
    · rintro ⟨a, ha, n, hn, hp, hx⟩
      have hab := hbs a (.inr ⟨n, hn, ha, hp⟩)
      rcases h.nb_le hn hx with he | he
      exacts [ZFSet.mem_irrefl _ (he ▸ hab), ZFSet.mem_asymm hab he]
  have hgi := isFunction_of_isFunc hgf
  have hgp {z : ZFSet.{u}} (hz : z ∈ aleph1In N) : ZFSet.pair z (apply g z) ∈ g :=
    pair_apply_mem hgi ((dom_eq_of_isFunc hgf).symm ▸ hz)
  -- a sequence whose members are above the values of `g` at earlier members
  obtain ⟨e, he, hef, hes⟩ := exists_recursion_of_definable (M := N) (R := fun ξ r y ↦ y ∉ γ ∧
      y ∉ ξ ∧ ∀ η ∈ ξ, ∀ z ∈ aleph1In N, ZFSet.pair η z ∈ r → ∀ a ∈ aleph1In N,
        ZFSet.pair z a ∈ g → a ∈ y) hW hWo hW hγ (by unfold Definable3; definable_terms)
  have hei := isFunction_of_isFunc hef
  have hem {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In N) : apply e ξ ∈ aleph1In N :=
    apply_mem_codomain hef hξ
  have hep {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In N) : ZFSet.pair ξ (apply e ξ) ∈ e :=
    pair_apply_mem hei ((dom_eq_of_isFunc hef).symm ▸ hξ)
  have hes' {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In N) : apply e ξ ∉ γ ∧ apply e ξ ∉ ξ ∧
      ∀ η ∈ ξ, apply g (apply e η) ∈ apply e ξ := by
    have hξN := trans hW hξ
    obtain ⟨h₁, h₂, h₃⟩ := hes ξ hξ (by
      obtain ⟨b, hb, hbη⟩ := exists_countable_bound hξN (isCountableIn_of_mem_aleph1In hξ)
        (R := fun η y ↦ ∃ z ∈ aleph1In N, ZFSet.pair η z ∈ e ∧ ZFSet.pair z y ∈ g)
        (by unfold Definable2; definable_terms) fun η hη ↦ by
          have hη := hem (hWo.isTransitive.mem_trans hη hξ)
          exact ⟨_, apply_mem_codomain hgf hη, _, hη, hep (hWo.isTransitive.mem_trans ‹_› hξ),
            hgp hη⟩
      obtain ⟨c, hc, hcb⟩ := exists_finite_bound (N := N) (F := {b, γ, ξ}) (by simp) (by
        rintro x (rfl | rfl | rfl)
        exacts [hb, hγ, hξ])
      refine ⟨c, hc, fun h ↦ ZFSet.mem_asymm h (hcb γ (by simp)),
        fun h ↦ ZFSet.mem_asymm h (hcb ξ (by simp)), fun η hη z _ hz a _ ha ↦ ?_⟩
      obtain ⟨y, hy, z', -, h₁, h₂⟩ := hbη η hη
      obtain rfl := hei.2 _ _ _ h₁ (mem_restrict.mp hz).1
      obtain rfl := hgi.2 _ _ _ h₂ ha
      exact (hWo.mem hc).isTransitive.mem_trans hy (hcb b (by simp)))
    refine ⟨h₁, h₂, fun η hη ↦ ?_⟩
    have hηW := hWo.isTransitive.mem_trans hη hξ
    exact h₃ η hη _ (hem hηW) (mem_restrict.mpr ⟨hep hηW, η, hη, _, rfl⟩) _
      (apply_mem_codomain hgf (hem hηW)) (hgp (hem hηW))
  let Y := ZFSet.sep (fun x ↦ ∃ ξ ∈ aleph1In N, ∃ z ∈ aleph1In N, ZFSet.pair ξ z ∈ e ∧
    ZFSet.pair z x ∈ f) (aleph1In N)
  have hY : Y ∈ N := sep_mem' hW (by definable_terms)
  have hYu : ¬ IsCountableIn N Y := fun hYc ↦ by
    obtain ⟨b, hb, hYb⟩ := exists_bound_of_isCountableIn_aleph1 hY ZFSet.sep_subset hYc
    have hx := apply_mem_codomain hff (hem hb)
    have := hYb _ (ZFSet.mem_sep.mpr ⟨hx, b, hb, _, hem hb, hep hb, hfp (hem hb)⟩)
    -- `b ≤ e b ≤ f (e b) < b`
    rcases (hWo.mem hb).mem_trichotomous (hWo.mem (hem hb)) with h' | h' | h'
    · exact hle _ (hem hb) ((hWo.mem (hem hb)).isTransitive.mem_trans this h')
    · exact hle _ (hem hb) (h' ▸ this)
    · exact (hes' hb).2.1 h'
  obtain ⟨c, hc, hcY⟩ := h.2.2.2 Y hY ZFSet.sep_subset hYu
  have hec := hem hc
  obtain ⟨hca, s, hsE, hsα, hsa⟩ := hgs _ hec
  have ha := apply_mem_codomain hgf hec
  obtain ⟨n, hn⟩ := h.exists_nb_disjoint (h.cpt_cov ((hE s).mp hsE).2) ha hsa
  have hca' : c ∈ apply g (apply e c) := by
    rcases (hWo.mem hc).mem_trichotomous (hWo.mem hec) with h' | h' | h'
    exacts [(hWo.mem ha).isTransitive.mem_trans h' hca,
      (congrArg (· ∈ apply g (apply e c)) h').mpr hca,
       ((hes' hc).2.1 h').elim]
  obtain ⟨b, hb, hab⟩ := hcY _ ha hca' _ (zfNat_mem_omega n)
  obtain ⟨hbW, η, hη, z, hz, hηz, hzb⟩ := ZFSet.mem_sep.mp hb
  obtain rfl := apply_eq_of_mem hei hηz
  have hearly (hηc : apply e η ∈ apply e c ∨ apply e η = apply e c) : False :=
    hn b (hsα _ hz hηc (hes' hη).1 b hbW hzb) hab
  rcases (hWo.mem hη).mem_trichotomous (hWo.mem hc) with h' | rfl | h'
  · exact hearly (.inl ((hWo.mem hec).isTransitive.mem_trans (hgs _ hz).1 ((hes' hc).2.2 η h')))
  · exact hearly (.inr rfl)
  · have h₁ := (hes' hη).2.2 c h'
    obtain rfl := apply_eq_of_mem hfi hzb
    refine hle _ hz ?_
    rcases h.nb_le (zfNat_mem_omega n) hab with h₂ | h₂
    exacts [h₂ ▸ h₁, (hWo.mem hz).isTransitive.mem_trans h₂ h₁]

end TopologyByExample.Forcing.SubOstaszewski
