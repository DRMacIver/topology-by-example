/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.FiniteSupport.Frame
public import TopologyByExample.Forcing.Preservation.CCCAlephs
public import TopologyByExample.Forcing.Preservation.NiceNames

/-!
# Preorders named by sets of conditions

Let `P` be a forcing poset. A function `F` on a set `X` whose values are sets of conditions of `P`
names the subset `{x ∈ X | F(x) meets G}` of `X` in the extension by a generic filter `G`. For
`X = W × W` this is a relation on `W`. We express in the model that it is a preorder, and that this
preorder has the countable chain condition.

* `nameValue`: the subset named by `F`.
* `fsInA_iff`: a condition forces `x` to belong to the named set if and only if `x` belongs to the
  set in all generic extensions by a filter with this condition.
* `namesPreorder_iff`: the names for preorders on `W` with largest element `e`.
* `namedPoset`: the poset of the extension that is given by such a name.
* `namesCCC_iff`: the names for preorders on `ω₁` with the countable chain condition.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The subset of `X` named by `F` for the generic set `G`. -/
def nameValue (X F G : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun x ↦ ∃ t ∈ apply F x, t ∈ G) X

theorem mem_nameValue {X F G x : ZFSet.{u}} :
    x ∈ nameValue X F G ↔ x ∈ X ∧ ∃ t ∈ apply F x, t ∈ G :=
  ZFSet.mem_sep

theorem nameValue_subset {X F G : ZFSet.{u}} : nameValue X F G ⊆ X := ZFSet.sep_subset

theorem nameValue_mem {N : Set ZFSet.{u}} [TransitiveModel N] {X F G : ZFSet.{u}} (hX : X ∈ N)
    (hF : F ∈ N) (hG : G ∈ N) : nameValue X F G ∈ N := by
  have h : Definable1 N fun x ↦ ∃ t ∈ apply F x, t ∈ G := by zfdef
  exact sep_mem_of_definable h hX

/-- Forced membership in a named set is definable. -/
theorem definable_fsInA {M : Set ZFSet.{u}} [TransitiveModel M]
    {P l F p x : (ℕ → ZFSet.{u}) → ZFSet.{u}} (hP : DefTerm M P)
    (hl : DefTerm M l) (hF : DefTerm M F) (hp : DefTerm M p) (hx : DefTerm M x) :
    DefinablePred M fun ρ ↦ FSInA (P ρ) (l ρ) (F ρ) (p ρ) (x ρ) :=
  .ball' hP (.imp (.mem' (.pair (.var 0) hp.shift) hl.shift) (.bex' hP.shift (.and
    (.mem' (.pair (.var 0) (.var 1)) hl.shift.shift) (.bex'
      (.apply hF.shift.shift hx.shift.shift) (.and
        (.mem' (.var 0) hP.shift.shift.shift)
        (.mem' (.pair (.var 1) (.var 0)) hl.shift.shift.shift))))))

section

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P : ForcingPoset M} {F p q x : ZFSet.{u}}

theorem FSInA.mono (h : FSInA P.P P.le F p x) (hq : P.Le q p) : FSInA P.P P.le F q x :=
  fun r hr hrq ↦ h r hr (P.le_trans hrq hq)

theorem fsInA_of_le {t : ZFSet.{u}} (ht : t ∈ apply F x) (h : P.Le p t) :
    FSInA P.P P.le F p x :=
  fun q hq hqp ↦ ⟨q, hq, P.le_refl q hq, t, ht, h.mem_right, P.le_trans hqp h⟩

theorem definable_fsInA_poset (hF : F ∈ M) : Definable2 M (FSInA P.P P.le F) :=
  definable_fsInA (.const P.P_mem) (.const P.le_mem) (.const hF) (.var 0) (.var 1)

/-- Forced membership holds in the extension. -/
theorem FSInA.exists_mem (h : FSInA P.P P.le F p x) (hF : F ∈ M) (hx : x ∈ M)
    {K : Set ZFSet.{u}} (hK : IsGeneric P K) (hp : p ∈ K) : ∃ t ∈ apply F x, t ∈ K := by
  have h1 := definable_le P
  have h2 := apply_mem hF hx
  have hd : Definable1 M fun r ↦ ∃ t ∈ apply F x, P.Le r t := by zfdef [h1]
  obtain ⟨r, hr, ⟨t, ht, hrt⟩, -⟩ := hK.meets_definable_denseBelow hp hd fun q hq hqp ↦ by
    obtain ⟨r, hr, hrq, t, ht, -, hrt⟩ := h q hq hqp
    exact ⟨r, hr, hrq, t, ht, hrt⟩
  exact ⟨t, ht, hK.upward hr hrt.mem_right hrt⟩

theorem mem_nameValue_genericSet {X : ZFSet.{u}} {K : Set ZFSet.{u}} (hK : IsGeneric P K) :
    x ∈ nameValue X F (genericSet P K) ↔ x ∈ X ∧ ∃ t ∈ apply F x, t ∈ K := by
  simp only [mem_nameValue, mem_genericSet hK.subset]

/-- Membership in the extension is forced. -/
theorem exists_fsInA_of_mem {K : Set ZFSet.{u}} (hK : IsFilter P K) {t : ZFSet.{u}}
    (ht : t ∈ apply F x) (htK : t ∈ K) (hp : p ∈ K) : ∃ q ∈ K, P.Le q p ∧ FSInA P.P P.le F q x := by
  obtain ⟨q, hq, hqp, hqt⟩ := hK.directed hp htK
  exact ⟨q, hq, hqp, fsInA_of_le ht hqt⟩

end

section Extension

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {W F p x : ZFSet.{u}}

/-- A condition forces membership in a named set if and only if membership holds in all generic
extensions by filters containing it. -/
theorem fsInA_iff (hF : F ∈ M.carrier) (hp : p ∈ P.P) (hx : x ∈ M.carrier) :
    FSInA P.P P.le F p x ↔ ∀ K : Set ZFSet.{u}, IsGeneric P K → p ∈ K → ∃ t ∈ apply F x, t ∈ K := by
  refine ⟨fun h K hK hpK ↦ h.exists_mem hF hx hK hpK, fun h q hq hqp ↦ ?_⟩
  obtain ⟨K, hK, hqK⟩ := exists_generic M P hq
  obtain ⟨t, ht, htK⟩ := h K hK (hK.upward hqK hp hqp)
  obtain ⟨r, hr, hrq, hrt⟩ := hK.directed hqK htK
  exact ⟨r, hK.subset hr, hrq, t, ht, hK.subset htK, hrt⟩

/-- The poset on `W` given by a name for a preorder. -/
def namedPoset (hW : W ∈ M.carrier) (h0 : ∅ ∈ W) (hF : F ∈ M.carrier)
    (h : NamesPreorder W P.P P.le P.one F) {K : Set ZFSet.{u}} (hK : IsGeneric P K) :
    ForcingPoset (M.extend P hK).carrier where
  P := W
  le := nameValue (ZFSet.prod W W) F (genericSet P K)
  one := ∅
  P_mem := subset_genericExtension _ hK.one_mem hW
  le_mem := nameValue_mem (subset_genericExtension _ hK.one_mem (prod_mem hW hW))
    (subset_genericExtension _ hK.one_mem hF) (genericSet_mem_genericExtension _ hK.toIsFilter)
  one_mem := empty_mem _
  one_mem_P := h0
  le_subset := nameValue_subset
  le_refl := fun ξ hξ ↦ (mem_nameValue_genericSet hK).mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hξ⟩,
    FSInA.exists_mem (h.1 ξ hξ) hF (trans (prod_mem hW hW) (ZFSet.pair_mem_prod.mpr ⟨hξ, hξ⟩)) hK
      hK.one_mem⟩
  le_trans := fun ξ η ζ h1 h2 ↦ by
    obtain ⟨h1, t, ht, htK⟩ := (mem_nameValue_genericSet hK).mp h1
    obtain ⟨h2, s, hs, hsK⟩ := (mem_nameValue_genericSet hK).mp h2
    obtain ⟨hξ, hη⟩ := ZFSet.pair_mem_prod.mp h1
    obtain ⟨-, hζ⟩ := ZFSet.pair_mem_prod.mp h2
    obtain ⟨p, hp, hpt, hps⟩ := hK.directed htK hsK
    have h3 := ZFSet.pair_mem_prod.mpr ⟨hξ, hζ⟩
    exact (mem_nameValue_genericSet hK).mpr ⟨h3, FSInA.exists_mem (h.2.2 p (hK.subset hp) ξ hξ η hη
      ζ hζ (fsInA_of_le ht hpt) (fsInA_of_le hs hps)) hF (trans (prod_mem hW hW) h3) hK hp⟩
  le_one := fun ξ hξ ↦ (mem_nameValue_genericSet hK).mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, h0⟩,
    FSInA.exists_mem (h.2.1 ξ hξ) hF (trans (prod_mem hW hW) (ZFSet.pair_mem_prod.mpr ⟨hξ, h0⟩)) hK
      hK.one_mem⟩

/-- A name is a name for a preorder with largest element `∅` if and only if its value in each
generic extension is one. -/
theorem namesPreorder_iff (hW : W ∈ M.carrier) (h0 : ∅ ∈ W) (hF : F ∈ M.carrier) :
    NamesPreorder W P.P P.le P.one F ↔ ∀ K : Set ZFSet.{u}, IsGeneric P K →
      let R := nameValue (ZFSet.prod W W) F (genericSet P K)
      (∀ ξ ∈ W, ZFSet.pair ξ ξ ∈ R) ∧ (∀ ξ ∈ W, ZFSet.pair ξ ∅ ∈ R) ∧
      (∀ ξ η ζ, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R) := by
  constructor
  · intro h K hK
    let Q := namedPoset hW h0 hF h hK
    exact ⟨Q.le_refl, Q.le_one, fun _ _ _ h1 h2 ↦ Q.le_trans h1 h2⟩
  · intro h
    have hm {ξ η : ZFSet.{u}} (hξ : ξ ∈ W) (hη : η ∈ W) : ZFSet.pair ξ η ∈ M.carrier :=
      trans (prod_mem hW hW) (ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩)
    refine ⟨fun ξ hξ ↦ (fsInA_iff hF P.one_mem_P (hm hξ hξ)).mpr fun K hK _ ↦
        ((mem_nameValue_genericSet hK).mp ((h K hK).1 ξ hξ)).2,
      fun ξ hξ ↦ (fsInA_iff hF P.one_mem_P (hm hξ h0)).mpr fun K hK _ ↦
        ((mem_nameValue_genericSet hK).mp ((h K hK).2.1 ξ hξ)).2,
      fun p hp ξ hξ η hη ζ hζ h1 h2 ↦ (fsInA_iff hF hp (hm hξ hζ)).mpr fun K hK hpK ↦
        ((mem_nameValue_genericSet hK).mp ((h K hK).2.2 ξ η ζ ?_ ?_)).2⟩
    · exact (mem_nameValue_genericSet hK).mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩,
        FSInA.exists_mem h1 hF (hm hξ hη) hK hpK⟩
    · exact (mem_nameValue_genericSet hK).mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hη, hζ⟩,
        FSInA.exists_mem h2 hF (hm hη hζ) hK hpK⟩

end Extension

/-- No condition and no name in `C` give an unbounded subset of `ω₁` that is an antichain of the
preorder named by `F`. -/
def NamesCCC (M : Set ZFSet.{u}) [TransitiveModel M] (C P l F : ZFSet.{u}) : Prop :=
  ∀ g ∈ C, ∀ p ∈ P,
    ¬ ((∀ γ ∈ aleph1In M, ∀ q ∈ P, ZFSet.pair q p ∈ l →
          ∃ r ∈ P, ZFSet.pair r q ∈ l ∧ ∃ ξ ∈ aleph1In M, γ ∈ ξ ∧ FSInA P l g r ξ) ∧
       (∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M, ξ ≠ η →
          ∀ q ∈ P, ZFSet.pair q p ∈ l → FSInA P l g q ξ → FSInA P l g q η →
            ∀ r ∈ P, ZFSet.pair r q ∈ l → ∀ ζ ∈ aleph1In M,
              ¬ (FSNameMem P l F r ζ ξ ∧ FSNameMem P l F r ζ η)))

theorem definable_namesCCC {M : Set ZFSet.{u}} [TransitiveModel M] {C : ZFSet.{u}} (hC : C ∈ M)
    {P l F : (ℕ → ZFSet.{u}) → ZFSet.{u}} (hP : DefTerm M P) (hl : DefTerm M l)
    (hF : DefTerm M F) : DefinablePred M fun ρ ↦ NamesCCC M C (P ρ) (l ρ) (F ρ) := by
  have hw := DefTerm.const (V := M) (aleph1In_mem (M := M))
  have hp (k : ℕ) := hP.lift k
  have hl' (k : ℕ) := hl.lift k
  have hF' (k : ℕ) := hF.lift k
  refine .ball' (.const hC) (.ball' (hp 1) (.not (.and ?_ ?_)))
  · refine .ball' hw (.ball' (hp 3) (.imp (.mem' (.pair (.var 0) (.var 2)) (hl' 4)) (.bex' (hp 4)
      (.and (.mem' (.pair (.var 0) (.var 1)) (hl' 5)) (.bex' hw (.and (.mem' (.var 3) (.var 0))
        ?_))))))
    exact definable_fsInA (hp 6) (hl' 6) (.var 5) (.var 1) (.var 0)
  · refine .ball' hw (.ball' hw (.imp (.not (.eq' (.var 1) (.var 0))) (.ball' (hp 4) (.imp
      (.mem' (.pair (.var 0) (.var 3)) (hl' 5)) (.imp ?_ (.imp ?_ (.ball' (hp 5) (.imp
        (.mem' (.pair (.var 0) (.var 1)) (hl' 6)) (.ball' hw (.not (.and ?_ ?_)))))))))))
    · exact definable_fsInA (hp 5) (hl' 5) (.var 4) (.var 0) (.var 2)
    · exact definable_fsInA (hp 5) (hl' 5) (.var 4) (.var 0) (.var 1)
    · exact definable_nameMem (hp 7) (hl' 7) (hF' 7) (.var 1) (.var 0) (.var 4)
    · exact definable_nameMem (hp 7) (hl' 7) (hF' 7) (.var 1) (.var 0) (.var 3)

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {F C : ZFSet.{u}}

/-- Over a poset with the countable chain condition, a name passes the test if and only if its value
in each generic extension has the countable chain condition. -/
theorem namesCCC_iff (hc : HasCCC M.carrier P) (h0 : ∅ ∈ aleph1In M.carrier) (hF : F ∈ M.carrier)
    (hCM : C ∈ M.carrier) (hC : ∀ g ∈ M.carrier,
      ZFSet.IsFunc (aleph1In M.carrier) (antichainsIn M.carrier P) g → g ∈ C)
    (hpre : NamesPreorder (aleph1In M.carrier) P.P P.le P.one F) :
    NamesCCC M.carrier C P.P P.le F ↔ ∀ (K : Set ZFSet.{u}) (hK : IsGeneric P K),
      HasCCC (M.extend P hK).carrier (namedPoset aleph1In_mem h0 hF hpre hK) := by
  have hw : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hPM := P.P_mem
  have hle := definable_le P
  have hpair {ξ η : ZFSet.{u}} (hξ : ξ ∈ aleph1In M.carrier) (hη : η ∈ aleph1In M.carrier) :
      ZFSet.pair ξ η ∈ M.carrier := pair_mem (trans hw hξ) (trans hw hη)
  have hm : Definable3 M.carrier fun p ξ η ↦ FSNameMem P.P P.le F p ξ η :=
    definable_nameMem (.const hPM) (.const P.le_mem) (.const hF) (.var 0) (.var 1) (.var 2)
  constructor
  · intro h K hK A hA hanti
    by_contra hunc
    have hunb := (unbounded_aleph1_iff_not_isCountableIn_ext M P hc hK hA hanti.1).mpr hunc
    obtain ⟨τ, hτ, hn, rfl⟩ := hA
    obtain ⟨g, hg, -, hgτ⟩ := ccc_nice_antichain_map M P hw hτ hn
    obtain ⟨hgM, hgf⟩ := (mem_funsIn hw (antichainsIn_mem (M := M.carrier) (poset := P))).mp hg
    have hgA (ξ : ZFSet.{u}) (hξ : ξ ∈ aleph1In M.carrier) := hgτ ξ hξ K hK
    have hgd := definable_fsInA_poset (P := P) hgM
    let D := ZFSet.sep (fun p ↦ (∃ γ ∈ aleph1In M.carrier, ∀ r ∈ P.P, P.Le r p →
        ∀ ξ ∈ aleph1In M.carrier, γ ∈ ξ → ¬ FSInA P.P P.le g r ξ) ∨
      ∃ ξ ∈ aleph1In M.carrier, ∃ η ∈ aleph1In M.carrier, ξ ≠ η ∧ FSInA P.P P.le g p ξ ∧
        FSInA P.P P.le g p η ∧ ∃ ζ ∈ aleph1In M.carrier, FSNameMem P.P P.le F p ζ ξ ∧
          FSNameMem P.P P.le F p ζ η) P.P
    have hD : D ∈ M.carrier := sep_mem_of_definable (by zfdef [hgd, hle, hm]) hPM
    obtain ⟨p, hpK, hp⟩ := hK.meets_dense D hD fun w hwP ↦ by
      have h1 := h g (hC g hgM hgf) w hwP
      rw [Classical.not_and_iff_not_or_not] at h1
      rcases h1 with h1 | h1
      · push Not at h1
        obtain ⟨γ, hγ, q, hq, hqw, h1⟩ := h1
        exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, .inl ⟨γ, hγ, h1⟩⟩, hqw⟩
      · push Not at h1
        obtain ⟨ξ, hξ, η, hη, hne, q, hq, hqw, h2, h3, r, hr, hrq, ζ, hζ, h4⟩ := h1
        exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inr ⟨ξ, hξ, η, hη, hne, h2.mono hrq, h3.mono hrq,
          ζ, hζ, h4⟩⟩, P.le_trans hrq hqw⟩
    obtain ⟨hpP, ⟨γ, hγ, hp⟩ | ⟨ξ, hξ, η, hη, hne, h1, h2, ζ, hζ, h3, h4⟩⟩ := ZFSet.mem_sep.mp hp
    · obtain ⟨ξ, hξA, hγξ⟩ := hunb γ hγ
      have hξ := hanti.1 hξA
      obtain ⟨t, ht, htK⟩ := (hgA ξ hξ).mp hξA
      obtain ⟨q, hq, hqp, h⟩ := exists_fsInA_of_mem hK.toIsFilter ht htK hpK
      exact hp q (hK.subset hq) hqp ξ hξ hγξ h
    · refine hanti.2 ξ ((hgA ξ hξ).mpr (h1.exists_mem hgM (trans hw hξ) hK hpK)) η
        ((hgA η hη).mpr (h2.exists_mem hgM (trans hw hη) hK hpK)) hne ⟨ζ, hζ, ?_, ?_⟩
      · exact (mem_nameValue_genericSet hK).mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hζ, hξ⟩,
          FSInA.exists_mem h3 hF (hpair hζ hξ) hK hpK⟩
      · exact (mem_nameValue_genericSet hK).mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hζ, hη⟩,
          FSInA.exists_mem h4 hF (hpair hζ hη) hK hpK⟩
  · rintro h g hg p hp ⟨h1, h2⟩
    have hgM := trans hCM hg
    have hgd := definable_fsInA_poset (P := P) hgM
    obtain ⟨K, hK, hpK⟩ := exists_generic M P hp
    have hMN : M.carrier ⊆ (M.extend P hK).carrier := subset_genericExtension _ hK.one_mem
    let A := nameValue (aleph1In M.carrier) g (genericSet P K)
    have hA : A ∈ (M.extend P hK).carrier :=
      nameValue_mem (hMN hw) (hMN hgM) (genericSet_mem_genericExtension _ hK.toIsFilter)
    refine (unbounded_aleph1_iff_not_isCountableIn_ext M P hc hK hA nameValue_subset).mp
      (fun γ hγ ↦ ?_) (h K hK A hA ⟨nameValue_subset, fun ξ hξ η hη hne hcomp ↦ ?_⟩)
    · have hγM := trans hw hγ
      have hd : Definable1 M.carrier fun r ↦ ∃ ξ ∈ aleph1In M.carrier, γ ∈ ξ ∧
        FSInA P.P P.le g r ξ := by zfdef [hgd]
      obtain ⟨r, hr, ⟨ξ, hξ, hγξ, h3⟩, -⟩ := hK.meets_definable_denseBelow hpK hd (h1 γ hγ)
      exact ⟨ξ, (mem_nameValue_genericSet hK).mpr
        ⟨hξ, h3.exists_mem hgM (trans hw hξ) hK hr⟩, hγξ⟩
    · obtain ⟨hξ, t₁, ht₁, h₁⟩ := (mem_nameValue_genericSet hK).mp hξ
      obtain ⟨hη, t₂, ht₂, h₂⟩ := (mem_nameValue_genericSet hK).mp hη
      obtain ⟨ζ, hζ, h3, h4⟩ := hcomp
      obtain ⟨-, t₃, ht₃, h₃⟩ := (mem_nameValue_genericSet hK).mp h3
      obtain ⟨-, t₄, ht₄, h₄⟩ := (mem_nameValue_genericSet hK).mp h4
      obtain ⟨p₁, hp₁, h01, h5⟩ := exists_fsInA_of_mem hK.toIsFilter ht₁ h₁ hpK
      obtain ⟨p₂, hp₂, h12, h6⟩ := exists_fsInA_of_mem hK.toIsFilter ht₂ h₂ hp₁
      obtain ⟨p₃, hp₃, h23, h7⟩ := exists_fsInA_of_mem hK.toIsFilter ht₃ h₃ hp₂
      obtain ⟨p₄, hp₄, h34, h8⟩ := exists_fsInA_of_mem hK.toIsFilter ht₄ h₄ hp₃
      exact h2 ξ hξ η hη hne p₂ (hK.subset hp₂) (P.le_trans h12 h01) (h5.mono h12) h6 p₄
        (hK.subset hp₄) (P.le_trans h34 h23) ζ hζ ⟨h7.mono h34, h8⟩

/-- A definable family of sets of conditions has a name by antichains: the members of a generic
filter lie below members of `U x` exactly for the `x` in the value of the name. -/
theorem exists_antichain_name {M : Set ZFSet.{u}} [TransitiveModel M] (P : ForcingPoset M)
    {X : ZFSet.{u}} (hX : X ∈ M) {U : ZFSet.{u} → ZFSet.{u} → Prop} (hU : Definable2 M U) :
    ∃ F ∈ funsIn M X (antichainsIn M P), ∀ K : Set ZFSet.{u}, IsGeneric P K →
      nameValue X F (genericSet P K) = ZFSet.sep (fun x ↦ ∃ r ∈ K, U x r) X := by
  have hPM := P.P_mem
  have hle := definable_le P
  have hAM := antichainsIn_mem (M := M) (poset := P)
  let D (x : ZFSet.{u}) := ZFSet.sep (fun r ↦ ∃ u ∈ P.P, U x u ∧ P.Le r u) P.P
  have hR : Definable2 M fun x A ↦ (∀ a ∈ A, ∃ u ∈ P.P, U x u ∧ P.Le a u) ∧
      ∀ r ∈ P.P, (∃ u ∈ P.P, U x u ∧ P.Le r u) → ∃ a ∈ A, ∃ s ∈ P.P, P.Le s r ∧ P.Le s a := by
    zfdef [hU, hle]
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable hX hAM hR fun x hx ↦ by
    have hxM := trans hX hx
    have hD : D x ∈ M := sep_mem_of_definable (by zfdef [hU, hle]) hPM
    obtain ⟨A, hA, hAD, hm⟩ := exists_max_antichain_in_subset P hD ZFSet.sep_subset
    exact ⟨A, hA, fun a ha ↦ (ZFSet.mem_sep.mp (hAD ha)).2,
      fun r hr h ↦ hm r (ZFSet.mem_sep.mpr ⟨hr, h⟩)⟩
  refine ⟨F, (mem_funsIn hX hAM).mpr ⟨hF, hFf⟩, fun K hK ↦ ZFSet.ext fun x ↦ ?_⟩
  rw [mem_nameValue_genericSet hK, ZFSet.mem_sep]
  refine and_congr_right fun hx ↦ ⟨fun ⟨t, ht, htK⟩ ↦ ?_, fun ⟨r, hr, hU'⟩ ↦ ?_⟩
  · obtain ⟨u, hu, hxu, htu⟩ := (hFs x hx).1 t ht
    exact ⟨u, hK.upward htK hu htu, hxu⟩
  · have hAa := (mem_antichainsIn P).mp (apply_mem_codomain hFf hx)
    have hAM' := hAa.1
    obtain ⟨w, hw, ⟨a, ha, hwa⟩, -⟩ := hK.meets_definable_denseBelow hr
      (Q := fun w ↦ ∃ a ∈ apply F x, P.Le w a) (by zfdef [hle]) fun q hq hqr ↦ by
        obtain ⟨a, ha, s, hs, hsq, hsa⟩ := (hFs x hx).2 q hq ⟨r, hK.subset hr, hU', hqr⟩
        exact ⟨s, hs, hsq, a, ha, hsa⟩
    exact ⟨a, ha, hK.upward hw (hAa.2.1 ha) hwa⟩

end TopologyByExample.Forcing
