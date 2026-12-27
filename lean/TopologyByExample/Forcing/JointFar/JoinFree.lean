/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.FarRelationRows.GoodSets
public import TopologyByExample.Forcing.JointFar.Join
public import TopologyByExample.Forcing.JointFar.Ultra
public import TopologyByExample.Forcing.Model.Elements
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
import TopologyByExample.Forcing.SouslinFree.Catch

/-!
# The join of two relations without free sequences

If two relations of being far have no free sequence of length `ω₁`, then their join has none. This
corresponds to the fact that the product of two compact countably tight spaces is countably tight.

Let `(A_ξ, B_ξ)` be a free sequence for the join. For each `η < ω₁` there is an ultrafilter `p_η`
which contains `B_ξ` for `ξ ≤ η` and `A_ξ` for `ξ > η`, and there is an ultrafilter `z` which
contains all sets which belong to `p_η` for all large `η`. Call a set positive if it belongs to
some `p_η`. We apply the theorem on countable families of positive sets to the first relation and
the sets which are positive on each set around `z` for the second relation, and then to the second
relation. This gives a positive set `G` such that `G ∩ A_ξ` is not positive for uncountably many
`ξ`. This is a contradiction, because `G` belongs to some `p_η`, which contains `A_ξ` for `ξ > η`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FarRelationRows.Joint

open TransitiveModel IndependentSplitting

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A B C F W X z R R' : ZFSet.{u}}

/-! ### Sets around an ultrafilter -/

theorem IsUltra.of_around (S : FarRel V R) (h : IsUltra V z) (hW : W ∈ realsIn V)
    (h' : Around V R z W) : W ∈ z :=
  let ⟨_, hF, hFz, h'⟩ := h'
  h.up hFz hW (S.subset hW hF h')

theorem IsUltra.around_inter (S : FarRel V R) (h : IsUltra V z) (hW : W ∈ realsIn V)
    (hX : X ∈ realsIn V) (h₁ : Around V R z W) (h₂ : Around V R z X) : Around V R z (W ∩ X) :=
  h₁.inter S h.inter hW hX h₂

theorem IsUltra.around_omega (h0 : Far R ∅ ZFSet.omega) (h : IsUltra V z) :
    Around V R z ZFSet.omega := by
  have hco : co ZFSet.omega.{u} = ∅ := (ZFSet.eq_empty _).mpr fun n hn ↦
    (mem_co.mp hn).2 (mem_co.mp hn).1
  have h0r : ∅ ∈ realsIn V := mem_reals.mpr ⟨empty_mem V, ZFSet.empty_subset _⟩
  rcases h.ultra _ omega_reals with h' | h'
  · exact ⟨_, omega_reals, h', hco.symm ▸ h0⟩
  · exact (h.empty (hco ▸ h')).elim

/-- If `C` is far from a member of an ultrafilter in the join, then the ultrafilter is around two
sets for the two relations whose intersection is disjoint from `C`. -/
theorem IsUltra.exists_around (S : FarRel V R) (S' : FarRel V R') (h0 : Far R ∅ ZFSet.omega)
    (h0' : Far R' ∅ ZFSet.omega) (h : IsUltra V z) (hF : F ∈ z) (hA : Far (joinRel V R R') A F) :
    ∃ X ∈ realsIn V, ∃ X' ∈ realsIn V, Around V R z X ∧ Around V R' z X' ∧
      ∀ n ∈ A, n ∈ X → n ∉ X' := by
  let Q (A : ZFSet.{u}) := ∃ X ∈ realsIn V, ∃ X' ∈ realsIn V, Around V R z X ∧ Around V R' z X' ∧
    ∀ n ∈ A, n ∈ X → n ∉ X'
  have hw := h.around_omega h0
  have hw' := h.around_omega h0'
  have hu {A C} (h₁ : Q A) (h₂ : Q C) : Q (A ∪ C) := by
    obtain ⟨X, hX, X', hX', h1, h2, h3⟩ := h₁
    obtain ⟨Y, hY, Y', hY', h4, h5, h6⟩ := h₂
    refine ⟨_, inter_reals hX hY, _, inter_reals hX' hY', h.around_inter S hX hY h1 h4,
      h.around_inter S' hX' hY' h2 h5, fun n hn hn1 hn2 ↦ ?_⟩
    obtain ⟨h7, h8⟩ := ZFSet.mem_inter.mp hn1
    obtain ⟨h9, h10⟩ := ZFSet.mem_inter.mp hn2
    exact (ZFSet.mem_union.mp hn).elim (h3 n · h7 h9) (h6 n · h8 h10)
  have hb {A C} (hA : A ∈ realsIn V) (hC : C ∈ realsIn V) (hCz : C ∈ z)
      (hf : Far R A C ∨ Far R' A C) : Q A := by
    have hAc := co_co (sub_omega hA)
    rcases hf with hf | hf
    · exact ⟨_, co_mem hA, _, omega_reals, ⟨C, hC, hCz, hAc.symm ▸ hf⟩, hw',
        fun n hn hn' ↦ ((mem_co.mp hn').2 hn).elim⟩
    · exact ⟨_, omega_reals, _, co_mem hA, hw, ⟨C, hC, hCz, hAc.symm ▸ hf⟩,
        fun n hn _ hn' ↦ (mem_co.mp hn').2 hn⟩
  refine (join_induct (Q := fun A C ↦ (C ∈ z → Q A) ∧ (A ∈ z → Q C)) (fun A _ C _ h ↦ h.symm)
    (fun A hA A' hA' C _ hs h' ↦ ⟨fun hC ↦ ?_, fun hAz ↦ h'.2 (h.up hAz hA' hs)⟩)
    (fun A hA A' hA' C _ h₁ h₂ ↦ ⟨fun hC ↦ hu (h₁.1 hC) (h₂.1 hC), fun h' ↦
      (h.of_union hA hA' h').elim h₁.2 h₂.2⟩) (fun A hA C hC h' ↦ ⟨(hb hA hC · h'), fun hAz ↦
        hb hC hA hAz (h'.imp (S.symm hA hC) (S'.symm hA hC))⟩) hA).1 hF
  obtain ⟨X, hX, X', hX', h1, h2, h3⟩ := h'.1 hC
  exact ⟨X, hX, X', hX', h1, h2, fun n hn ↦ h3 n (hs hn)⟩

/-! ### The ultrafilters given by a free sequence -/

/-- A free sequence gives ultrafilters `p_η` which contain the second sets with number at most `η`
and the first sets with larger number, and an ultrafilter each member of which is in some `p_η`. -/
theorem exists_ultras (hCH : CHIn V) (hA : A ∈ V) (hB : B ∈ V)
    (h : IsFreeSequenceOn V (aleph1In V) (realsIn V) ZFSet.omega R A B) :
    ∃ p ∈ V, (∀ η ∈ aleph1In V, IsUltra V (apply p η) ∧
      (∀ ξ ∈ aleph1In V, ξ ⊆ η → apply B ξ ∈ apply p η) ∧
        ∀ ξ ∈ aleph1In V, η ∈ ξ → apply A ξ ∈ apply p η) ∧
      ∃ z ∈ V, IsUltra V z ∧ (∀ ξ ∈ aleph1In V, apply B ξ ∈ z) ∧
        ∀ K ∈ z, ∃ η ∈ aleph1In V, K ∈ apply p η := by
  obtain ⟨hAf, hBf, -, hfree⟩ := h
  have h1 := aleph1In_mem (M := V)
  have hO := isOrdinal_aleph1In (M := V)
  have hP := realsIn_mem (V := V)
  have hPP := powersetIn_mem hP
  have hfin := finSubsetsIn_mem h1
  have hAp {ξ} (hξ : ξ ∈ aleph1In V) : ZFSet.pair ξ (apply A ξ) ∈ A :=
    pair_apply_mem (isFunction_of_isFunc hAf) ((dom_eq_of_isFunc hAf).symm ▸ hξ)
  have hBp {ξ} (hξ : ξ ∈ aleph1In V) : ZFSet.pair ξ (apply B ξ) ∈ B :=
    pair_apply_mem (isFunction_of_isFunc hBf) ((dom_eq_of_isFunc hBf).symm ▸ hξ)
  have hAa {ξ a} (h : ZFSet.pair ξ a ∈ A) : apply A ξ = a :=
    apply_eq_of_mem (isFunction_of_isFunc hAf) h
  have hBa {ξ a} (h : ZFSet.pair ξ a ∈ B) : apply B ξ = a :=
    apply_eq_of_mem (isFunction_of_isFunc hBf) h
  -- the property of the ultrafilters
  let U (y : ZFSet.{u}) : Prop := ∅ ∉ y ∧ (∀ A ∈ y, ∀ C ∈ y, A ∩ C ∈ y) ∧
    ∀ A ∈ realsIn V, A ∈ y ∨ co A ∈ y
  have hU : Definable1 V U := by
    refine .and ?_ (.and ?_ ?_)
    · zfdef
    · exact .ball' (.var 0) (.ball' (.var 1) (.mem' (.inter (.var 1) (.var 0)) (.var 2)))
    · exact .ball' (.const hP) (.or (.mem' (.var 0) (.var 1))
        (.mem' (defTerm_co (.var 0)) (.var 1)))
  have hUi {y} (hy : y ∈ powersetIn V (realsIn V)) (h : U y) : IsUltra V y :=
    ⟨((mem_powersetIn hP).mp hy).2, h.1, h.2.1, h.2.2⟩
  obtain ⟨p, hp, hpf, hps⟩ := exists_selector_of_definable (M := V) (I := aleph1In V)
    (B := powersetIn V (realsIn V)) (P := fun η y ↦ U y ∧ ∀ ξ ∈ aleph1In V, ∀ a ∈ realsIn V,
      (ξ ⊆ η → ZFSet.pair ξ a ∈ B → a ∈ y) ∧ (η ∈ ξ → ZFSet.pair ξ a ∈ A → a ∈ y)) h1 hPP
    (by zfdef [hU]) fun η hη ↦ by
      have hηV := trans h1 hη
      let F := ZFSet.sep (fun X ↦ ∃ s ∈ finSubsetsIn V (aleph1In V),
        ∃ t ∈ finSubsetsIn V (aleph1In V), ((∀ ξ ∈ s, ξ ⊆ η) ∧ ∀ ξ ∈ t, η ∈ ξ) ∧
          ∀ n ∈ ZFSet.omega, (∀ ξ ∈ s, ∀ a ∈ realsIn V, ZFSet.pair ξ a ∈ B → n ∈ a) →
            (∀ ξ ∈ t, ∀ a ∈ realsIn V, ZFSet.pair ξ a ∈ A → n ∈ a) → n ∈ X) (realsIn V)
      have hF : F ∈ V := sep_mem_of_definable (by zfdef) hP
      have h0 : ∅ ∈ finSubsetsIn V (aleph1In V) :=
        mem_finSubsetsIn_of_finite h1 (by simp) (ZFSet.empty_subset _)
      have hsing {ξ} (hξ : ξ ∈ aleph1In V) : {ξ} ∈ finSubsetsIn V (aleph1In V) :=
        mem_finSubsetsIn_of_finite h1 (by simp) fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hξ
      have hun {s t} (hs : s ∈ finSubsetsIn V (aleph1In V))
          (ht : t ∈ finSubsetsIn V (aleph1In V)) : s ∪ t ∈ finSubsetsIn V (aleph1In V) :=
        mem_finSubsetsIn_of_finite h1 (((finite_of_mem_finSubsetsIn h1 hs).union
          (finite_of_mem_finSubsetsIn h1 ht)).subset fun x hx ↦ ZFSet.mem_union.mp hx)
          fun x hx ↦ (ZFSet.mem_union.mp hx).elim (((mem_finSubsetsIn h1).mp hs).2.1 ·)
            (((mem_finSubsetsIn h1).mp ht).2.1 ·)
      have hpart {s} (hs : s ∈ finSubsetsIn V (aleph1In V)) : s ∈ V ∧ s ⊆ aleph1In V ∧
          ∃ n ∈ ZFSet.omega.{u}, HasInjectionIn V s n := by
        obtain ⟨hs, hs', h⟩ := (mem_finSubsetsIn h1).mp hs
        exact ⟨hs, hs', (isFiniteIn_iff_exists_hasInjectionIn_omega hs).mp h⟩
      have hsub {X} (hX : X ∈ F) := (ZFSet.mem_sep.mp hX).1
      obtain ⟨y, hy, hyU, hFy⟩ := exists_isUltra hCH hF (fun _ ↦ hsub) (fun X hX Y hY ↦ by
        obtain ⟨hX, s, hs, t, ht, ⟨h2, h3⟩, h4⟩ := ZFSet.mem_sep.mp hX
        obtain ⟨hY, s', hs', t', ht', ⟨h2', h3'⟩, h4'⟩ := ZFSet.mem_sep.mp hY
        refine ZFSet.mem_sep.mpr ⟨inter_reals hX hY, _, hun hs hs', _, hun ht ht',
          ⟨fun ξ hξ ↦ (ZFSet.mem_union.mp hξ).elim (h2 ξ) (h2' ξ),
            fun ξ hξ ↦ (ZFSet.mem_union.mp hξ).elim (h3 ξ) (h3' ξ)⟩, fun n hn h5 h6 ↦
              ZFSet.mem_inter.mpr ⟨h4 n hn (fun ξ hξ ↦ h5 ξ (ZFSet.mem_union.mpr (.inl hξ)))
                fun ξ hξ ↦ h6 ξ (ZFSet.mem_union.mpr (.inl hξ)),
                h4' n hn (fun ξ hξ ↦ h5 ξ (ZFSet.mem_union.mpr (.inr hξ)))
                  fun ξ hξ ↦ h6 ξ (ZFSet.mem_union.mpr (.inr hξ))⟩⟩) (fun h ↦ by
        obtain ⟨-, s, hs, t, ht, ⟨h2, h3⟩, h4⟩ := ZFSet.mem_sep.mp h
        obtain ⟨n, hn, h5, h6⟩ := hfree η hη s (hpart hs).1 t (hpart ht).1 (hpart hs).2
          (hpart ht).2 h2 h3
        refine ZFSet.notMem_empty n (h4 n hn (fun ξ hξ a _ ha ↦ ?_) fun ξ hξ a _ ha ↦ ?_)
        · obtain ⟨b, -, hb, hnb⟩ := h5 ξ hξ
          exact hBa ha ▸ (hBa hb).symm ▸ hnb
        · obtain ⟨b, -, hb, hnb⟩ := h6 ξ hξ
          exact hAa ha ▸ (hAa hb).symm ▸ hnb)
        ⟨_, ZFSet.mem_sep.mpr ⟨omega_reals, _, h0, _, h0, ⟨fun ξ hξ ↦
          (ZFSet.notMem_empty ξ hξ).elim, fun ξ hξ ↦ (ZFSet.notMem_empty ξ hξ).elim⟩,
            fun n hn _ _ ↦ hn⟩⟩
      refine ⟨y, (mem_powersetIn hP).mpr ⟨hy, hyU.sub⟩, ⟨hyU.empty, hyU.inter, hyU.ultra⟩,
        fun ξ hξ a ha ↦ ⟨fun hs hp ↦ hFy (ZFSet.mem_sep.mpr ⟨ha, _, hsing hξ, _, h0,
          ⟨fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hs, fun x hx ↦
            (ZFSet.notMem_empty x hx).elim⟩, fun n _ h' _ ↦
              h' ξ (ZFSet.mem_singleton.mpr rfl) a ha hp⟩),
          fun hs hp ↦ hFy (ZFSet.mem_sep.mpr ⟨ha, _, h0, _, hsing hξ,
            ⟨fun x hx ↦ (ZFSet.notMem_empty x hx).elim, fun x hx ↦
              ZFSet.mem_singleton.mp hx ▸ hs⟩, fun n _ _ h' ↦
                h' ξ (ZFSet.mem_singleton.mpr rfl) a ha hp⟩)⟩⟩
  have hpu {η} (hη : η ∈ aleph1In V) := hUi (apply_mem_codomain hpf hη) (hps η hη).1
  have hpB {η ξ} (hη : η ∈ aleph1In V) (hξ : ξ ∈ aleph1In V) (h : ξ ⊆ η) :
      apply B ξ ∈ apply p η :=
    ((hps η hη).2 ξ hξ _ (apply_mem_codomain hBf hξ)).1 h (hBp hξ)
  refine ⟨p, hp, fun η hη ↦ ⟨hpu hη, fun ξ hξ ↦ hpB hη hξ, fun ξ hξ h ↦
    ((hps η hη).2 ξ hξ _ (apply_mem_codomain hAf hξ)).2 h (hAp hξ)⟩, ?_⟩
  let F := ZFSet.sep (fun X ↦ ∃ γ ∈ aleph1In V, ∀ η ∈ aleph1In V, γ ⊆ η → X ∈ apply p η) (realsIn V)
  have hF : F ∈ V := by
    refine sep_mem_of_definable ?_ hP
    unfold Definable1
    exact .bex' (.const h1) (.ball' (.const h1)
      (.imp (.subset' (.var 1) (.var 0)) (.mem' (.var 2) (.apply (.const hp) (.var 0)))))
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In V := omega_subset_aleph1In ZFSet.omega_zero
  obtain ⟨z, hz, hzU, hFz⟩ := exists_isUltra hCH hF ZFSet.sep_subset (fun X hX Y hY ↦ by
    obtain ⟨hX, γ, hγ, h2⟩ := ZFSet.mem_sep.mp hX
    obtain ⟨hY, γ', hγ', h3⟩ := ZFSet.mem_sep.mp hY
    obtain ⟨δ, hδ, h4, h5⟩ := exists_aleph1In_upper hγ hγ'
    exact ZFSet.mem_sep.mpr ⟨inter_reals hX hY, δ, hδ, fun η hη h ↦ (hpu hη).inter _
      (h2 η hη (h4.trans h)) _ (h3 η hη (h5.trans h))⟩) (fun h ↦ by
    obtain ⟨-, γ, hγ, h2⟩ := ZFSet.mem_sep.mp h
    exact (hpu hγ).empty (h2 γ hγ fun _ h ↦ h)) ⟨apply B ∅, ZFSet.mem_sep.mpr
      ⟨apply_mem_codomain hBf h0, ∅, h0, fun η hη _ ↦ hpB hη h0 (ZFSet.empty_subset _)⟩⟩
  refine ⟨z, hz, hzU, fun ξ hξ ↦ hFz (ZFSet.mem_sep.mpr ⟨apply_mem_codomain hBf hξ, ξ, hξ,
    fun η hη h ↦ hpB hη hξ h⟩), fun K hK ↦ ?_⟩
  by_contra! hno
  have hKr := hzU.sub hK
  have h2 : co K ∈ z := hFz (ZFSet.mem_sep.mpr ⟨co_mem hKr, ∅, omega_subset_aleph1In
    ZFSet.omega_zero, fun η hη _ ↦ ((hpu hη).ultra K hKr).resolve_left (hno η hη)⟩)
  refine hzU.empty ?_
  convert hzU.inter _ hK _ h2
  symm
  rw [ZFSet.eq_empty]
  exact fun n hn ↦ (mem_co.mp (ZFSet.mem_inter.mp hn).2).2 (ZFSet.mem_inter.mp hn).1

/-- **The join of two relations without free sequences has no free sequence.** -/
theorem noFree_join (hCH : CHIn V) (S : FarRel V R) (S' : FarRel V R')
    (h0 : Far R ∅ ZFSet.omega) (h0' : Far R' ∅ ZFSet.omega) (hN : NoFree V R)
    (hN' : NoFree V R') : NoFree V (joinRel V R R') := by
  intro A hA B hB hfree
  obtain ⟨p, hp, hpU, z, hz, hzU, hzB, hzp⟩ := exists_ultras hCH hA hB hfree
  obtain ⟨hAf, hBf, hfar, -⟩ := hfree
  have h1 := aleph1In_mem (M := V)
  have hO := isOrdinal_aleph1In (M := V)
  have hP := realsIn_mem (V := V)
  have hAr {ξ} (hξ : ξ ∈ aleph1In V) : apply A ξ ∈ realsIn V := apply_mem_codomain hAf hξ
  have hfar' {ξ} (hξ : ξ ∈ aleph1In V) : Far (joinRel V R R') (apply A ξ) (apply B ξ) :=
    hfar ξ hξ _ (hAr hξ) _ (apply_mem_codomain hBf hξ)
      (pair_apply_mem (isFunction_of_isFunc hAf) ((dom_eq_of_isFunc hAf).symm ▸ hξ))
      (pair_apply_mem (isFunction_of_isFunc hBf) ((dom_eq_of_isFunc hBf).symm ▸ hξ))
  have h0r : ∅ ∈ realsIn V := mem_reals.mpr ⟨empty_mem V, ZFSet.empty_subset _⟩
  -- the sets which are not positive
  let J := ZFSet.sep (fun K ↦ ∀ η ∈ aleph1In V, K ∉ apply p η) (realsIn V)
  have hJ : J ∈ V := by
    refine sep_mem_of_definable ?_ hP
    unfold Definable1
    exact .ball' (.const h1) (.not (.mem' (.var 1) (.apply (.const hp) (.var 0))))
  have hJs {K L} (hK : K ∈ realsIn V) (hL : L ∈ J) (hs : K ⊆ L) : K ∈ J :=
    ZFSet.mem_sep.mpr ⟨hK, fun η hη h ↦ (ZFSet.mem_sep.mp hL).2 η hη
      ((hpU η hη).1.up h (ZFSet.mem_sep.mp hL).1 hs)⟩
  have hJu {K L} (hK : K ∈ J) (hL : L ∈ J) : K ∪ L ∈ J := by
    obtain ⟨hK, hK'⟩ := ZFSet.mem_sep.mp hK
    obtain ⟨hL, hL'⟩ := ZFSet.mem_sep.mp hL
    exact ZFSet.mem_sep.mpr ⟨union_reals hK hL, fun η hη h ↦
      ((hpU η hη).1.of_union hK hL h).elim (hK' η hη) (hL' η hη)⟩
  have hJz {K} (hK : K ∈ z) : K ∉ J := fun h ↦
    let ⟨η, hη, h'⟩ := hzp K hK
    (ZFSet.mem_sep.mp h).2 η hη h'
  have hJ0 : ∅ ∈ J := ZFSet.mem_sep.mpr ⟨h0r, fun η hη ↦ (hpU η hη).1.empty⟩
  have har := definable_around S' hz
  have hinter : ∀ a ∈ V, ∀ b ∈ V, a ∩ b ∈ V := fun a ha b hb ↦ inter_mem ha hb
  have hw' := hzU.around_omega h0'
  -- the first relation
  let J₁ := ZFSet.sep (fun K ↦ ∃ X ∈ realsIn V, Around V R' z X ∧ K ∩ X ∈ J) (realsIn V)
  have hJ₁ : J₁ ∈ V := by
    refine sep_mem_of_definable ?_ hP
    unfold Definable1
    exact .bex' (.const hP) (.and (har.app (.var 0))
      (.mem' (.inter (.var 1) (.var 0)) (.const hJ)))
  obtain ⟨C, hC, hCr, hCc, hCp, hCd⟩ := S.exists_family hN hJ₁ (ZFSet.mem_sep.mpr ⟨h0r, _,
    omega_reals, hw', hJs (inter_reals h0r omega_reals) hJ0 zfInter_subset_left⟩) hz
    (fun K hK h ↦ by
      obtain ⟨-, X, hX, h2, h3⟩ := ZFSet.mem_sep.mp h
      exact hJz (hzU.inter _ hK _ (hzU.of_around S' hX h2)) h3) hzU.inter omega_reals
        (hzU.around_omega h0)
  obtain ⟨O, hO, hOu⟩ := exists_unbounded_piece hC hCc h1
    (R := fun O ξ ↦ ∃ Y ∈ realsIn V, Around V R' z Y ∧ O ∩ apply A ξ ∩ Y ∈ J)
    (.bex' (.const hP) (.and (har.app (.var 0)) (.mem' (.inter (.inter (.var 1)
      (.apply (.const hA) (.var 2))) (.var 0)) (.const hJ))))
    (fun β hβ ↦ ⟨_, isLimitOrdinal_aleph1In.2.2 β hβ, ZFSet.mem_insert _ _⟩) (fun _ h ↦ h)
    fun ξ hξ ↦ by
      obtain ⟨X, hX, X', hX', h2, h3, h4⟩ :=
        hzU.exists_around S S' h0 h0' (hzB ξ hξ) (hfar' hξ)
      obtain ⟨O, hO, h5⟩ := hCd X hX h2
      obtain ⟨-, Y, hY, h6, h7⟩ := ZFSet.mem_sep.mp h5
      have hY' := inter_reals hX' hY
      refine ⟨O, hO, _, hY', hzU.around_inter S' hX' hY h3 h6,
        hJs (inter_reals (inter_reals (hCr hO) (hAr hξ)) hY') h7 fun n hn ↦ ?_⟩
      simp only [ZFSet.mem_inter, mem_co] at hn ⊢
      exact ⟨⟨hn.1.1, sub_omega (hCr hO) hn.1.1, fun h ↦ h4 n hn.1.2 h hn.2.1⟩, hn.2.2⟩
  have hOr := hCr hO
  have hOV := trans hP hOr
  have hOp {X} (hX : X ∈ realsIn V) (h : Around V R' z X) : O ∩ X ∉ J := by
    obtain ⟨K, hK, h2, h3⟩ := (hCp O hO).1
    exact fun h4 ↦ h3 (ZFSet.mem_sep.mpr ⟨hK, X, hX, h, hJs (inter_reals hK hX) h4 fun n hn ↦
      let ⟨h5, h6⟩ := ZFSet.mem_inter.mp hn
      ZFSet.mem_inter.mpr ⟨S.subset hOr hK h2 h5, h6⟩⟩)
  -- the second relation
  let J₂ := ZFSet.sep (fun K ↦ K ∩ O ∈ J) (realsIn V)
  have hJ₂ : J₂ ∈ V := by
    refine sep_mem_of_definable ?_ hP
    unfold Definable1
    exact .mem' (.inter (.var 0) (.const hOV)) (.const hJ)
  let z' := ZFSet.sep (fun K ↦ ∃ X ∈ realsIn V, Around V R' z X ∧ O ∩ X ⊆ K) (realsIn V)
  have hz' : z' ∈ V := by
    refine sep_mem_of_definable ?_ hP
    unfold Definable1
    exact .bex' (.const hP) (.and (har.app (.var 0))
      (.subset' (.inter (.const hOV) (.var 0)) (.var 1)))
  have hz'a {X} (hX : X ∈ realsIn V) (h : Around V R' z X) : Around V R' z' X := by
    obtain ⟨F, hF, hFz, h⟩ := h
    obtain ⟨D, hD, h2, h3⟩ := S'.between (co_mem hX) hF h
    exact ⟨D, hD, ZFSet.mem_sep.mpr ⟨hD, D, hD, ⟨F, hF, hFz, h3⟩, zfInter_subset_right⟩, h2⟩
  obtain ⟨C', hC', hCr', hCc', hCp', hCd'⟩ := S'.exists_family hN' hJ₂ (ZFSet.mem_sep.mpr ⟨h0r,
    hJs (inter_reals h0r hOr) hJ0 zfInter_subset_left⟩) hz' (fun K hK h ↦ by
      obtain ⟨hK, X, hX, h2, h3⟩ := ZFSet.mem_sep.mp hK
      exact hOp hX h2 (hJs (inter_reals hOr hX) (ZFSet.mem_sep.mp h).2 fun n hn ↦
        ZFSet.mem_inter.mpr ⟨h3 hn, zfInter_subset_left hn⟩)) (fun K hK L hL ↦ by
      obtain ⟨hK, X, hX, h2, h3⟩ := ZFSet.mem_sep.mp hK
      obtain ⟨hL, Y, hY, h4, h5⟩ := ZFSet.mem_sep.mp hL
      refine ZFSet.mem_sep.mpr ⟨inter_reals hK hL, _, inter_reals hX hY,
        hzU.around_inter S' hX hY h2 h4, fun n hn ↦ ?_⟩
      obtain ⟨hn, hn'⟩ := ZFSet.mem_inter.mp hn
      exact ZFSet.mem_inter.mpr ⟨h3 (ZFSet.mem_inter.mpr ⟨hn, zfInter_subset_left hn'⟩),
        h5 (ZFSet.mem_inter.mpr ⟨hn, zfInter_subset_right hn'⟩)⟩) omega_reals (hz'a omega_reals hw')
  let E := ZFSet.sep (fun ξ ↦ ∃ Y ∈ realsIn V, Around V R' z Y ∧ O ∩ apply A ξ ∩ Y ∈ J) (aleph1In V)
  have hE : E ∈ V := by
    refine sep_mem_of_definable ?_ h1
    unfold Definable1
    exact .bex' (.const hP) (.and (har.app (.var 0)) (.mem' (.inter
      (.inter (.const hOV) (.apply (.const hA) (.var 1))) (.var 0)) (.const hJ)))
  obtain ⟨O', hO', hOu'⟩ := exists_unbounded_piece hC' hCc' hE
    (R := fun O' ξ ↦ O' ∩ O ∩ apply A ξ ∈ J)
    (.mem' (.inter (.inter (.var 0) (.const hOV)) (.apply (.const hA) (.var 1)))
      (.const hJ))
    (fun β hβ ↦
      let ⟨ξ, hξ, h, h'⟩ := hOu β hβ
      ⟨ξ, ZFSet.mem_sep.mpr ⟨hξ, h⟩, h'⟩) ZFSet.sep_subset fun ξ hξ ↦ by
      obtain ⟨hξ, Y, hY, h2, h3⟩ := ZFSet.mem_sep.mp hξ
      obtain ⟨O', hO', h4⟩ := hCd' Y hY (hz'a hY h2)
      refine ⟨O', hO', hJs (inter_reals (inter_reals (hCr' hO') hOr) (hAr hξ))
        (hJu h3 (ZFSet.mem_sep.mp h4).2) fun n hn ↦ ?_⟩
      have := sub_omega hOr (x := n)
      simp only [ZFSet.mem_inter, ZFSet.mem_union, mem_co] at hn ⊢
      tauto
  obtain ⟨K, hK, h2, h3⟩ := (hCp' O' hO').1
  have hKO := inter_reals hK hOr
  obtain ⟨η, hη, h4⟩ : ∃ η ∈ aleph1In V, K ∩ O ∈ apply p η := by
    by_contra! hno
    exact h3 (ZFSet.mem_sep.mpr ⟨hK, ZFSet.mem_sep.mpr ⟨hKO, hno⟩⟩)
  obtain ⟨ξ, hξ, h5, hηξ⟩ := hOu' η hη
  have hξ := ZFSet.sep_subset hξ
  have hU := (hpU η hη).1
  refine (ZFSet.mem_sep.mp h5).2 η hη (hU.up (hU.inter _ h4 _ ((hpU η hη).2.2 ξ hξ hηξ))
    (inter_reals (inter_reals (hCr' hO') hOr) (hAr hξ)) fun n hn ↦ ?_)
  obtain ⟨h6, h7⟩ := ZFSet.mem_inter.mp hn
  obtain ⟨h8, h9⟩ := ZFSet.mem_inter.mp h6
  exact ZFSet.mem_inter.mpr ⟨ZFSet.mem_inter.mpr ⟨S'.subset (hCr' hO') hK h2 h8, h9⟩, h7⟩

end TopologyByExample.Forcing.FarRelationRows.Joint
