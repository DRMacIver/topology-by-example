/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoveredNodes.TwoSteps
public import TopologyByExample.Forcing.CoveredNodes.Internal
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.QSetIteration.Truth
import TopologyByExample.Forcing.CoveredNodes.Cover

/-!
# Finite covers in extensions by posets with centred families

Let `S` be a set of nodes in a countable transitive model `M`, and let `P` be a poset of `M` with
the property `HasCentred` for a class of extensions of `M` in which uncountable families of basic
open sets have finite covers. We show that then such families have finite covers in the extensions
of `M` by `P`. These extensions need not belong to the class.

Given a family in the extension, we choose in the ground model uncountably many conditions which
decide members of the family. In some model of the class uncountably many of these conditions have
lower bounds for finite subsets, and one of the members decided by them is covered by finitely many
earlier ones. A common lower bound of finitely many conditions forces this. As the covering property
of finitely many given members is the same in all models, it holds in the extension.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel Runs SubOstaszewski
open TopologyByExample.Forcing.CompactLSpaces

variable {M : CTM.{u}} {Nice : CTM.{u} → Prop} {P : ForcingPoset M.carrier}

/-- Membership in a set of the extension is decided by a set of the ground model. -/
private theorem exists_forced {G : Set ZFSet.{u}} (hG : IsGeneric P G) {A X : ZFSet.{u}}
    (hA : A ∈ M.carrier) (hX : X ∈ (M.extend P hG).carrier) :
    ∃ E ∈ M.carrier, (∀ p q z, P.Le q p → ZFSet.pair p z ∈ E → ZFSet.pair q z ∈ E) ∧
      ∀ z ∈ A, z ∈ X ↔ ∃ p ∈ G, ZFSet.pair p z ∈ E := by
  obtain ⟨τ, hτ, hn, rfl⟩ := hX
  obtain ⟨E, hE, h1, h2⟩ := exists_forcing_relation M P (T := fun _ ρ ↦ ρ 0 ∈ ρ 2)
    (names := [τ]) (consts := []) (PureDelta0.mem 0 2).toPureFormula hA (by simp [hτ, hn])
    (by simp)
  refine ⟨E, hE, fun p q z hqp hpz ↦ ?_, h2 G hG⟩
  obtain ⟨hp, hz, h⟩ := (h1 p z).mp hpz
  exact (h1 q z).mpr ⟨ForcingPoset.Le.mem_left hqp, hz, fun H hH hq ↦ h H hH (hH.upward hq hp hqp)⟩

/-- The condition `q` decides that the section at `η` is `y`. -/
private def Decides (P : ForcingPoset M.carrier) (E q η y : ZFSet.{u}) : Prop :=
  ∀ x ∈ aleph1In M.carrier, (x ∈ y → ZFSet.pair q (ZFSet.pair η x) ∈ E) ∧
    (x ∉ y → ∀ r ∈ P.P, P.Le r q → ZFSet.pair r (ZFSet.pair η x) ∉ E)

private theorem exists_decides {G : Set ZFSet.{u}} (hG : IsGeneric P G) {E X η y : ZFSet.{u}}
    (hE : E ∈ M.carrier) (hEm : ∀ p q z, P.Le q p → ZFSet.pair p z ∈ E → ZFSet.pair q z ∈ E)
    (hX : ∀ z ∈ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier),
      z ∈ X ↔ ∃ p ∈ G, ZFSet.pair p z ∈ E) (hη : η ∈ aleph1In M.carrier)
    (hy : y ∈ finSets M.carrier) (hyX : ∀ x ∈ aleph1In M.carrier, x ∈ y ↔ ZFSet.pair η x ∈ X) :
    ∃ q ∈ G, Decides P E q η y := by
  have hO := aleph1In_mem (M := M.carrier)
  have hP := P.P_mem
  have hL := definable_le P
  have hηM := trans (M := M.carrier) hO hη
  have hyM := trans (M := M.carrier) finSets_mem hy
  -- finitely many positive facts
  obtain ⟨q₁, hq₁, h1⟩ : ∃ q ∈ G, ∀ x ∈ y, ZFSet.pair q (ZFSet.pair η x) ∈ E := by
    obtain ⟨hyO, hyf⟩ := mem_finSets.mp hy
    have key (s : Set ZFSet.{u}) (hs : s.Finite) : (∀ x ∈ s, x ∈ y) →
        ∃ q ∈ G, ∀ x ∈ s, ZFSet.pair q (ZFSet.pair η x) ∈ E := by
      induction s, hs using Set.Finite.induction_on with
      | empty => exact fun _ ↦ ⟨P.one, hG.one_mem, fun _ h ↦ h.elim⟩
      | @insert x s _ _ ih =>
        intro hs
        obtain ⟨q, hq, h⟩ := ih fun x hx ↦ hs x (.inr hx)
        have hx := hs x (.inl rfl)
        obtain ⟨p, hp, hpx⟩ := (hX _ (ZFSet.pair_mem_prod.mpr ⟨hη, hyO hx⟩)).mp
          ((hyX x (hyO hx)).mp hx)
        obtain ⟨r, hr, hrq, hrp⟩ := hG.directed hq hp
        refine ⟨r, hr, ?_⟩
        rintro x' (rfl | hx')
        exacts [hEm _ _ _ hrp hpx, hEm _ _ _ hrq (h x' hx')]
    exact key {x | x ∈ y} hyf fun _ h ↦ h
  -- the negative facts
  let Bad (q : ZFSet.{u}) : Prop := ∃ x ∈ aleph1In M.carrier, x ∉ y ∧
    ZFSet.pair q (ZFSet.pair η x) ∈ E
  obtain ⟨q₂, hq₂, h2⟩ := hG.meets_dense
    (ZFSet.sep (fun q ↦ Bad q ∨ ∀ r ∈ P.P, P.Le r q → ¬ Bad r) P.P)
    (sep_mem_of_definable (by unfold Bad; zfdef [hL]) hP) fun p hp ↦ by
      by_cases h : ∃ r ∈ P.P, P.Le r p ∧ Bad r
      · obtain ⟨r, hr, hrp, h⟩ := h
        exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inl h⟩, hrp⟩
      · push Not at h
        exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inr h⟩, P.le_refl p hp⟩
  have h2 : ∀ r ∈ P.P, P.Le r q₂ → ¬ Bad r := by
    refine (ZFSet.mem_sep.mp h2).2.resolve_left fun ⟨x, hx, hxy, h⟩ ↦ hxy ((hyX x hx).mpr ?_)
    exact (hX _ (ZFSet.pair_mem_prod.mpr ⟨hη, hx⟩)).mpr ⟨q₂, hq₂, h⟩
  obtain ⟨q, hq, h3, h4⟩ := hG.directed hq₁ hq₂
  exact ⟨q, hq, fun x hx ↦ ⟨fun hxy ↦ hEm _ _ _ h3 (h1 x hxy), fun hxy r hr hrq h ↦
    h2 r hr (P.le_trans hrq h4) ⟨x, hx, hxy, h⟩⟩⟩

private theorem Decides.mono {E p q η y : ZFSet.{u}}
    (hEm : ∀ p q z, P.Le q p → ZFSet.pair p z ∈ E → ZFSet.pair q z ∈ E)
    (h : Decides P E p η y) (hqp : P.Le q p) : Decides P E q η y := fun x hx ↦
  ⟨fun hxy ↦ hEm _ _ _ hqp ((h x hx).1 hxy), fun hxy r hr hrq ↦
    (h x hx).2 hxy r hr (P.le_trans hrq hqp)⟩

private theorem finPart_mono {V W : Set ZFSet.{u}} (h : V ⊆ W) {o w c : ZFSet.{u}}
    (hc : FinPart V o w c) : FinPart W o w c :=
  let ⟨h1, n, hn, i, hi, h2⟩ := hc
  ⟨h1, n, hn, i, h hi, h2⟩

private theorem CoveredBy.congr {o w S Y Z Y' Z' ξ b : ZFSet.{u}} (h : CoveredBy o w S Y Z ξ b)
    (hY : ∀ η, η ∈ b ∨ η = ξ → ∀ x ∈ o, ZFSet.pair η x ∈ Y ↔ ZFSet.pair η x ∈ Y')
    (hZ : ∀ η, η ∈ b ∨ η = ξ → ∀ x ∈ o, ZFSet.pair η x ∈ Z ↔ ZFSet.pair η x ∈ Z') :
    CoveredBy o w S Y' Z' ξ b := by
  have hf {η m n} (hη : η ∈ b ∨ η = ξ) : Fits o S Y Z η m n ↔ Fits o S Y' Z' η m n :=
    forall₂_congr fun x hx ↦ by rw [hY η hη x hx, hZ η hη x hx]
  refine ⟨fun m hm n hn hmn hξ ↦ ?_, fun hξ ↦ ?_⟩
  · obtain ⟨η, hη, h'⟩ := h.1 m hm n hn hmn ((hf (.inr rfl)).mpr hξ)
    exact ⟨η, hη, (hf (.inl hη)).mp h'⟩
  · obtain ⟨η, hη, h'⟩ := h.2 fun x hx hxY ↦ hξ x hx ((hY ξ (.inr rfl) x hx).mp hxY)
    exact ⟨η, hη, fun x hx hxY ↦ h' x hx ((hY η (.inl hη) x hx).mpr hxY)⟩

/-- **Finite covers in the extension.** If a poset has the property of centred families for a class
of extensions of the ground model in which the nodes have finite covers, then the nodes have finite
covers in the extensions by the poset. -/
theorem HasCentred.isCoveredNodes (hP : HasCentred M Nice P) {S : ZFSet.{u}} (hS : S ∈ M.carrier)
    (h0 : ∃ N, Nice N) (hN : ∀ N, Nice N → M.carrier ⊆ N.carrier ∧
      aleph1In N.carrier = aleph1In M.carrier ∧
        IsCoveredNodes N.carrier (aleph1In N.carrier) ZFSet.omega S)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier) :
    IsCoveredNodes (M.extend P hG).carrier (aleph1In (M.extend P hG).carrier) ZFSet.omega S := by
  classical
  obtain ⟨N₀, hN₀⟩ := h0
  obtain ⟨-, h1₀, hc₀⟩ := hN N₀ hN₀
  rw [h1₀] at hc₀
  have hsub : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have hO := aleph1In_mem (M := M.carrier)
  have hOO := prod_mem hO hO
  have hw := omega_mem (M := M.carrier)
  have hΦ := finSets_mem (N := M.carrier)
  have hPM := P.P_mem
  have hL := definable_le P
  have hB := powersetIn_mem hOO
  have hfin (c) (hc : c ∈ (M.extend P hG).carrier)
      (h : FinPart (M.extend P hG).carrier (aleph1In M.carrier) ZFSet.omega c) :
      {x | x ∈ c}.Finite := (mem_finSets.mp ((finPart_iff hc).mp (h1.symm ▸ h))).2
  rw [h1]
  refine ⟨hc₀.coherent, hc₀.active, fun I hI Y hY Z hZ hIO hIu hYZ ↦ ?_⟩
  obtain ⟨EI, hEI, hEIm, hIE⟩ := exists_forced hG hO hI
  obtain ⟨EY, hEY, hEYm, hYE⟩ := exists_forced hG hOO hY
  obtain ⟨EZ, hEZ, hEZm, hZE⟩ := exists_forced hG hOO hZ
  -- the condition `q` decides finitely many members of the family and a cover
  let Sec (E q η X : ZFSet.{u}) : Prop := ∀ x ∈ aleph1In M.carrier,
    (ZFSet.pair η x ∈ X → ZFSet.pair q (ZFSet.pair η x) ∈ E) ∧
      (ZFSet.pair η x ∉ X → ∀ r ∈ P.P, P.Le r q → ZFSet.pair r (ZFSet.pair η x) ∉ E)
  let Good (q : ZFSet.{u}) : Prop := ∃ ξ ∈ aleph1In M.carrier, ∃ b ∈ finSets M.carrier,
    (∀ η ∈ b, η ∈ ξ) ∧ ∃ Y₀ ∈ powersetIn M.carrier (ZFSet.prod (aleph1In M.carrier)
      (aleph1In M.carrier)), ∃ Z₀ ∈ powersetIn M.carrier (ZFSet.prod (aleph1In M.carrier)
        (aleph1In M.carrier)), (∀ η ∈ aleph1In M.carrier, η ∈ b ∨ η = ξ →
          ZFSet.pair q η ∈ EI ∧ Sec EY q η Y₀ ∧ Sec EZ q η Z₀) ∧
            CoveredBy (aleph1In M.carrier) ZFSet.omega S Y₀ Z₀ ξ b
  have hGd : Definable1 M.carrier Good := by
    unfold Good Sec CoveredBy Fits Point Tr
    zfdef [hL]
  -- such conditions are dense below the generic filter
  have hdense (p₀) (hp₀ : p₀ ∈ G) : ∃ q ∈ P.P, P.Le q p₀ ∧ Good q := by
    have hp₀M := trans (M := M.carrier) hPM (hG.subset hp₀)
    let Rel (ξ q : ZFSet.{u}) : Prop := P.Le q p₀ ∧ ZFSet.pair q ξ ∈ EI ∧
      (∃ y ∈ finSets M.carrier, Decides P EY q ξ y) ∧ ∃ z ∈ finSets M.carrier, Decides P EZ q ξ z
    have hRd : Definable2 M.carrier Rel := by
      unfold Rel Decides
      zfdef [hL]
    let J := ZFSet.sep (fun ξ ↦ ∃ q ∈ P.P, Rel ξ q) (aleph1In M.carrier)
    have hJ : J ∈ M.carrier := sep_mem_of_definable (by zfdef [hRd]) hO
    have hJO : J ⊆ aleph1In M.carrier := ZFSet.sep_subset
    have hIJ (ξ) (hξ : ξ ∈ I) : ξ ∈ J := by
      have hξO := hIO ξ hξ
      obtain ⟨c, hc, hcf, hcY⟩ := hYZ ξ hξ
      have hsec (X : ZFSet.{u}) (hX : ∀ x ∈ aleph1In M.carrier, ZFSet.pair ξ x ∈ X → x ∈ c) :
          ∃ y ∈ finSets M.carrier, ∀ x ∈ aleph1In M.carrier, x ∈ y ↔ ZFSet.pair ξ x ∈ X := by
        have hf : {x | x ∈ aleph1In M.carrier ∧ ZFSet.pair ξ x ∈ X}.Finite :=
          (hfin c hc hcf).subset fun x hx ↦ hX x hx.1 hx.2
        obtain ⟨y, hy, hyx⟩ := CccPrecaliber.exists_finite_mem (M := M.carrier) hO hf.toFinset
          fun x hx ↦ (hf.mem_toFinset.mp hx).1
        exact ⟨y, hy, fun x hx ↦ (hyx x).trans (hf.mem_toFinset.trans (and_iff_right hx))⟩
      obtain ⟨y, hy, hyY⟩ := hsec Y fun x hx h ↦ hcY x hx (.inl h)
      obtain ⟨z, hz, hzZ⟩ := hsec Z fun x hx h ↦ hcY x hx (.inr h)
      obtain ⟨q₁, hq₁, h2⟩ := (hIE ξ hξO).mp hξ
      obtain ⟨q₂, hq₂, h3⟩ := exists_decides hG hEY hEYm hYE hξO hy hyY
      obtain ⟨q₃, hq₃, h4⟩ := exists_decides hG hEZ hEZm hZE hξO hz hzZ
      obtain ⟨r, hr, hr1, hr2⟩ := hG.directed hq₁ hq₂
      obtain ⟨s, hs, hs1, hs2⟩ := hG.directed hq₃ hp₀
      obtain ⟨q, hq, hqr, hqs⟩ := hG.directed hr hs
      exact ZFSet.mem_sep.mpr ⟨hξO, q, hG.subset hq, P.le_trans hqs hs2,
        hEIm _ _ _ (P.le_trans hqr hr1) h2, ⟨y, hy, h3.mono hEYm (P.le_trans hqr hr2)⟩, z, hz,
          h4.mono hEZm (P.le_trans hqs hs1)⟩
    have hJu : IsCofinalAleph1In M.carrier J := fun γ hγ ↦
      let ⟨ξ, hξ, h⟩ := hIu γ hγ
      ⟨ξ, hIJ ξ hξ, h⟩
    obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable (M := M.carrier)
      (I := aleph1In M.carrier) (B := P.P) (P := fun ξ q ↦ ξ ∈ J → Rel ξ q) hO hPM
      (by zfdef [hRd]) fun ξ _ ↦ by
        by_cases h : ξ ∈ J
        · obtain ⟨-, q, hq, h'⟩ := ZFSet.mem_sep.mp h
          exact ⟨q, hq, fun _ ↦ h'⟩
        · exact ⟨P.one, P.one_mem_P, fun h' ↦ (h h').elim⟩
    have hfi := isFunction_of_isFunc hff
    have hfp {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In M.carrier) : ZFSet.pair ξ (apply f ξ) ∈ f :=
      pair_apply_mem hfi ((dom_eq_of_isFunc hff).symm ▸ hξ)
    -- the sections decided by these conditions
    let X₀ (E : ZFSet.{u}) : ZFSet.{u} := ZFSet.pairSep (fun ξ x ↦ ∃ q ∈ P.P, ZFSet.pair ξ q ∈ f ∧
      ZFSet.pair q (ZFSet.pair ξ x) ∈ E) (aleph1In M.carrier) (aleph1In M.carrier)
    have hX₀ {E : ZFSet.{u}} (hE : E ∈ M.carrier) : X₀ E ∈ M.carrier :=
      pairSep_mem (by zfdef) hO hO
    have hX₀B {E : ZFSet.{u}} (hE : E ∈ M.carrier) : X₀ E ∈ powersetIn M.carrier
        (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) :=
      (mem_powersetIn hOO).mpr ⟨hX₀ hE, fun z hz ↦ by
        obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩⟩
    have hXm {E ξ x : ZFSet.{u}} (hξ : ξ ∈ aleph1In M.carrier) (hx : x ∈ aleph1In M.carrier) :
        ZFSet.pair ξ x ∈ X₀ E ↔ ZFSet.pair (apply f ξ) (ZFSet.pair ξ x) ∈ E := by
      refine ZFSet.mem_pairSep.trans ⟨fun ⟨a, _, b, _, he, q, _, hq, h⟩ ↦ ?_, fun h ↦
        ⟨ξ, hξ, x, hx, rfl, _, apply_mem_codomain hff hξ, hfp hξ, h⟩⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rwa [apply_eq_of_mem hfi hq]
    have hsec {E ξ y : ZFSet.{u}} (hξ : ξ ∈ aleph1In M.carrier) (h : Decides P E (apply f ξ) ξ y)
        {x : ZFSet.{u}} (hx : x ∈ aleph1In M.carrier) : ZFSet.pair ξ x ∈ X₀ E ↔ x ∈ y := by
      have hq := apply_mem_codomain hff hξ
      rw [hXm hξ hx]
      by_cases hxy : x ∈ y
      · exact iff_of_true ((h x hx).1 hxy) hxy
      · exact iff_of_false ((h x hx).2 hxy _ hq (P.le_refl _ hq)) hxy
    obtain ⟨N, hNn, J', hJ', hJJ, hJu', hcen⟩ := hP f hf hff J hJ hJO hJu
    obtain ⟨hMN, h1N, hcN⟩ := hN N hNn
    rw [h1N] at hcN
    obtain ⟨ξ, hξ, b, hb, hbf, hbJ, hcov⟩ := hcN.covered J' hJ' _ (hMN (hX₀ hEY)) _ (hMN (hX₀ hEZ))
      (fun ξ hξ ↦ hJO (hJJ hξ)) (fun γ hγ ↦ hJu' γ (h1N.symm ▸ hγ)) fun ξ hξ ↦ by
        have hξO := hJO (hJJ hξ)
        obtain ⟨-, -, ⟨y, hy, h2⟩, z, hz, h3⟩ := hfs ξ hξO (hJJ hξ)
        have hyz : y ∪ z ∈ finSets M.carrier := by
          obtain ⟨h4, h5⟩ := mem_finSets.mp hy
          obtain ⟨h6, h7⟩ := mem_finSets.mp hz
          exact mem_finSets.mpr ⟨fun x hx ↦ (ZFSet.mem_union.mp hx).elim (h4 ·) (h6 ·),
            (h5.union h7).subset fun _ hx ↦ ZFSet.mem_union.mp hx⟩
        have hyzM := trans (M := M.carrier) hΦ hyz
        refine ⟨_, hMN hyzM, finPart_mono hMN ((finPart_iff hyzM).mpr hyz), fun x hx h ↦ ?_⟩
        exact ZFSet.mem_union.mpr (h.imp (hsec hξO h2 hx).mp (hsec hξO h3 hx).mp)
    have hbF : {x | x ∈ b}.Finite :=
      (mem_finSets.mp ((finPart_iff hb).mp (h1N.symm ▸ hbf))).2
    obtain ⟨q, hq, hqf⟩ := hcen (insert ξ hbF.toFinset) fun i hi ↦ by
      rcases Finset.mem_insert.mp hi with rfl | hi
      exacts [hξ, (hbJ i (hbF.mem_toFinset.mp hi)).1]
    have hqb {η} (hη : η ∈ b ∨ η = ξ) : η ∈ J ∧ P.Le q (apply f η) := by
      rcases hη with hη | rfl
      · exact ⟨hJJ (hbJ η hη).1, hqf η (Finset.mem_insert_of_mem (hbF.mem_toFinset.mpr hη))⟩
      · exact ⟨hJJ hξ, hqf _ (Finset.mem_insert_self _ _)⟩
    have hSec {E η y : ZFSet.{u}} (hη : η ∈ aleph1In M.carrier) (hqη : P.Le q (apply f η))
        (hEm : ∀ p q z, P.Le q p → ZFSet.pair p z ∈ E → ZFSet.pair q z ∈ E)
        (h : Decides P E (apply f η) η y) : Sec E q η (X₀ E) := fun x hx ↦ by
      rw [hsec hη h hx]
      exact h.mono hEm hqη x hx
    refine ⟨q, hq, P.le_trans (hqb (.inr rfl)).2 (hfs ξ (hJO (hJJ hξ)) (hJJ hξ)).1, ξ,
      hJO (hJJ hξ), b, mem_finSets.mpr ⟨hbf.1, hbF⟩, fun η hη ↦ (hbJ η hη).2, _, hX₀B hEY, _,
        hX₀B hEZ, fun η hη hηb ↦ ?_, hcov⟩
    obtain ⟨hηJ, hqη⟩ := hqb hηb
    obtain ⟨-, h2, ⟨y, -, h3⟩, z, -, h4⟩ := hfs η hη hηJ
    exact ⟨hEIm _ _ _ hqη h2, hSec hη hqη hEYm h3, hSec hη hqη hEZm h4⟩
  obtain ⟨q, hq, h⟩ := hG.meets_dense
    (ZFSet.sep (fun q ↦ Good q ∨ ∀ r ∈ P.P, P.Le r q → ¬ Good r) P.P)
    (sep_mem_of_definable (by zfdef [hL, hGd]) hPM) fun p hp ↦ by
      by_cases h : ∃ r ∈ P.P, P.Le r p ∧ Good r
      · obtain ⟨r, hr, hrp, h⟩ := h
        exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inl h⟩, hrp⟩
      · push Not at h
        exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inr h⟩, P.le_refl p hp⟩
  have hgood : Good q := (ZFSet.mem_sep.mp h).2.resolve_right fun h ↦
    let ⟨r, hr, hrq, h'⟩ := hdense q hq
    h r hr hrq h'
  obtain ⟨ξ, hξ, b, hb, hbξ, Y₀, -, Z₀, -, hdec, hcov⟩ := hgood
  have hbO := (mem_finSets.mp hb).1
  have hmem {η} (hη : η ∈ b ∨ η = ξ) : η ∈ aleph1In M.carrier := by
    rcases hη with hη | rfl
    exacts [hbO hη, hξ]
  have hval {E X X₀ η : ZFSet.{u}} (hη : η ∈ b ∨ η = ξ)
      (hEm : ∀ p q z, P.Le q p → ZFSet.pair p z ∈ E → ZFSet.pair q z ∈ E)
      (hE : ∀ z ∈ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier),
        z ∈ X ↔ ∃ p ∈ G, ZFSet.pair p z ∈ E) (h : Sec E q η X₀) (x : ZFSet.{u})
      (hx : x ∈ aleph1In M.carrier) : ZFSet.pair η x ∈ X₀ ↔ ZFSet.pair η x ∈ X := by
    rw [hE _ (ZFSet.pair_mem_prod.mpr ⟨hmem hη, hx⟩)]
    refine ⟨fun h' ↦ ⟨q, hq, (h x hx).1 h'⟩, fun ⟨p, hp, hpx⟩ ↦ by_contra fun h' ↦ ?_⟩
    obtain ⟨r, hr, hrq, hrp⟩ := hG.directed hq hp
    exact (h x hx).2 h' r (hG.subset hr) hrq (hEm _ _ _ hrp hpx)
  have hIm {η} (hη : η ∈ b ∨ η = ξ) : η ∈ I :=
    (hIE η (hmem hη)).mpr ⟨q, hq, (hdec η (hmem hη) hη).1⟩
  have hbM := trans (M := M.carrier) hΦ hb
  exact ⟨ξ, hIm (.inr rfl), b, hsub hbM, finPart_mono hsub ((finPart_iff hbM).mpr hb),
    fun η hη ↦ ⟨hIm (.inl hη), hbξ η hη⟩, CoveredBy.congr hcov
      (fun η hη ↦ hval hη hEYm hYE (hdec η (hmem hη) hη).2.1)
      fun η hη ↦ hval hη hEZm hZE (hdec η (hmem hη) hη).2.2⟩

/-- Nodes which satisfy the four conditions for a compact L-space in all models of the class give
the principle of finite covers in the extension. -/
theorem HasCentred.coveredNodesIn (hP : HasCentred M Nice P) {S : ZFSet.{u}} (hS : S ∈ M.carrier)
    (h0 : ∃ N, Nice N) (hN : ∀ N, Nice N → M.carrier ⊆ N.carrier ∧
      aleph1In N.carrier = aleph1In M.carrier ∧
        IsLSpaceNodes N.carrier (aleph1In N.carrier) ZFSet.omega S)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier) :
    CoveredNodesIn (M.extend P hG).carrier :=
  ⟨S, subset_genericExtension P hG.one_mem hS, hP.isCoveredNodes hS h0 (fun N hNn ↦
    let ⟨h2, h3, h4⟩ := hN N hNn
    ⟨h2, h3, h4.isCoveredNodes (h2 hS)⟩) hG h1⟩

assert_standard_axioms HasCentred.coveredNodesIn

end TopologyByExample.Forcing.PnRows
