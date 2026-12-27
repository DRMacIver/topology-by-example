/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.MillerModels.StableReading
public import TopologyByExample.Forcing.MillerModels.UltraLocalize
public import TopologyByExample.Forcing.PPoint.LimitColour
import TopologyByExample.Forcing.Precaliber.Toolkit

/-!
# The forcing with big families has the Laver property modulo P-points

Let `m` be the generic real of the forcing with big families. For an infinite set `A` of numbers
in the ground model and functions `r`, `k` of the ground model, where `r` tends to infinity, there
is `n ∈ A` such that `m` has no element between `r n` and `k n`. If an ultrafilter of the ground
model generates an ultrafilter in the extension, then this holds for all `n` in some member of it.
By the stable reading of names, a function of the extension with values in finite sets of the
ground model is then determined, for these `n`, by the part of `m` below `r n`. So the extension has
the Laver property modulo the ultrafilter.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FilterMiller

open TransitiveModel PartitionForcing UltraLaver PPointLimit

section Numbers

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- A definable relation between sets gives one between numbers. -/
theorem numbers₂ {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 V R) :
    DefinablePred V (fun ρ ↦ R (zfNat (de ℕ (ρ 0))) (zfNat (de ℕ (ρ 1)))) := by
  have h1 : DefinablePred V (fun ρ ↦ de ℕ (ρ 1) = de ℕ (ρ 2)) :=
    (Term.ofDef (.var 1)).eq (.ofDef (.var 2))
  have h2 : DefinablePred V (fun ρ ↦ de ℕ (ρ 0) = de ℕ (ρ 3)) :=
    (Term.ofDef (.var 0)).eq (.ofDef (.var 3))
  have h : DefinablePred V (fun ρ ↦ ∃ a ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
      de ℕ a = de ℕ (ρ 0) ∧ de ℕ b = de ℕ (ρ 1) ∧ R a b) := by zfdef [h1, h2, hR]
  refine h.of_iff fun ρ _ ↦ ⟨?_, fun h ↦ ⟨_, zfNat_mem_omega _, _, zfNat_mem_omega _,
    de_en (α := ℕ) _, de_en (α := ℕ) _, h⟩⟩
  rintro ⟨a, ha, b, hb, h1, h2, h⟩
  have ha' : zfNat (de ℕ a) = a := en_de (α := ℕ) ha
  have hb' : zfNat (de ℕ b) = b := en_de (α := ℕ) hb
  rwa [← h1, ← h2, ha', hb']

/-- A function represented by a set is definable. -/
theorem term_of_width {c : ℕ → ℕ} {γ : ZFSet.{u}} (h : Width V c γ) :
    Term V (fun ρ ↦ c (de ℕ (ρ 0))) := by
  have hm := h.mem
  refine DefinablePred.of_iff (numbers₂ (R := fun y x ↦ ZFSet.pair x y ∈ γ) (by zfdef))
    fun ρ _ ↦ ⟨fun hp ↦ zfNat_injective (h.eq hp), fun he ↦ ?_⟩
  change de ℕ (ρ 0) = c (de ℕ (ρ 1)) at he
  rw [he]
  exact h.val _

/-- A definable function is represented by a set. -/
theorem exists_width_of_term {c : ℕ → ℕ} (h : Term V (fun ρ ↦ c (de ℕ (ρ 0)))) :
    ∃ γ, Width V c γ := by
  let R : ℕ → ℕ → Prop := fun n i ↦ i = c n
  have hR : DefinablePred V (fun ρ ↦ R (de ℕ (ρ 0)) (de ℕ (ρ 1))) :=
    (h.reindex (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
  have hmem {n : ℕ} {y : ZFSet.{u}} : ZFSet.pair (zfNat n) y ∈ graph.{u} R ↔ y = zfNat (c n) := by
    constructor
    · intro hy
      obtain ⟨a, -, b, hb, he, -⟩ := ZFSet.mem_pairSep.mp hy
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hb
      have : R n i := mem_graph.mp hy
      exact congrArg _ this
    · rintro rfl
      exact (mem_graph (R := R) (a := n) (b := c n)).mpr rfl
  refine ⟨graph R, graph_mem hR, ⟨fun z hz ↦ ?_, fun n hn ↦ ?_⟩, fun n ↦ hmem.mpr rfl⟩
  · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨_, hmem.mpr rfl, fun y hy ↦ hmem.mp hy⟩

variable {G : Set ZFSet.{u}}

/-- The generic real has long gaps, beginning at the values of `r` on a given infinite set. -/
theorem exists_gap (hG : IsGeneric (fmPoset V) G) {A : Set ℕ} (hA : Real V A)
    (hAi : ∀ m, ∃ n ∈ A, m ≤ n) {r k : ℕ → ℕ} (hr : Term V (fun ρ ↦ r (de ℕ (ρ 0))))
    (hk : Term V (fun ρ ↦ k (de ℕ (ρ 0)))) (hrg : Grows r) :
    ∃ n ∈ A, ∀ i ∈ realSet G, r n ≤ i → k n ≤ i := by
  let Q (p : Pre) : Prop := ∃ n, n ∈ A ∧ ∀ s ∈ p.S, ∀ i ∈ s, r n ≤ i → k n ≤ i
  have hQ : DefP V Q := by unfold DefP Q; pdef [Term.at hr, Term.at hk]
  obtain ⟨x, hx, h, -⟩ := hG.meets_definable_denseBelow hG.one_mem (Q := fun x ↦ Q (dp x))
    (hQ.of_iff fun _ _ ↦ Iff.rfl) fun x hx _ ↦ by
      obtain ⟨p, o, hp, hpo, rfl⟩ := mem_P_iff.mp hx
      obtain ⟨m, hm⟩ := exists_bound o
      obtain ⟨m', hm'⟩ := hrg m
      obtain ⟨n, hnA, hn⟩ := hAi m'
      let q : Pre := ⟨{z ∈ p.Z | ∀ a ∈ z, k n ≤ a}, {s ∈ p.S | ∀ a ∈ s, a ∉ o → k n ≤ a}⟩
      have hq : RealP V q := by
        refine PTerm.real (P := fun _ ↦ q) (ρ := fun _ ↦ ∅) ?_ fun _ ↦ empty_mem _
        have := hp.S
        have := hp.Z
        have hc := Term.const (N := V) (k n)
        pdef [hc]
      have hqo : Cond q o := by
        refine ⟨hpo.big.tail _, ⟨hpo.stem, fun _ h h' ↦ (h' h).elim⟩,
          fun s hs ↦ hpo.ext s hs.1, fun s hs z hz hsz ↦ ?_⟩
        obtain ⟨x, hx, h0, hS⟩ := hpo.step s hs.1 z hz.1 hsz
        refine ⟨x, hx, h0, hS, fun a ha hao ↦ ?_⟩
        exact (Finset.mem_union.mp ha).elim (hs.2 a · hao) fun h ↦ hz.2 a (hx h)
      refine ⟨_, cd_mem_P hq hqo, cd_le hq hp hqo hpo ⟨.of_subset fun _ h ↦ h.1, fun _ h ↦ h.1⟩, ?_⟩
      rw [dp_cd]
      refine ⟨n, hnA, fun s hs i his hri ↦ hs.2 i his fun hio ↦ ?_⟩
      exact absurd (hm i hio) (not_lt.mpr ((hm' n hn).trans hri))
  obtain ⟨p, o, hp, hpo, rfl⟩ := mem_P_iff.mp (hG.subset hx)
  rw [dp_cd] at h
  obtain ⟨n, hnA, h⟩ := h
  refine ⟨n, hnA, fun i hi hri ↦ ?_⟩
  obtain ⟨s, hs, his⟩ := realSet_sub hG hx hi
  exact h s hs i his hri

end Numbers

variable {V : CTM.{u}} {U : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- If `U` generates an ultrafilter in the extension, the gaps of the generic real beginning at
the values of `r` are long for all numbers in some member of `U`. -/
theorem exists_gaps (hG : IsGeneric (fmPoset V.carrier) G)
    (hU : ∀ A ∈ U, A ∈ V.carrier ∧ IsInfiniteSubOmega A)
    (hgen : Generates (V.extend _ hG).carrier U) {r k : ℕ → ℕ}
    (hr : Term V.carrier (fun ρ ↦ r (de ℕ (ρ 0))))
    (hk : Term V.carrier (fun ρ ↦ k (de ℕ (ρ 0)))) (hrg : Grows r) :
    ∃ A ∈ U, ∀ n, zfNat n ∈ A → ∀ i ∈ realSet G, r n ≤ i → k n ≤ i := by
  have hVW : V.carrier ⊆ (V.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  obtain ⟨ρ, hρ⟩ := exists_width_of_term hr
  obtain ⟨κ, hκ⟩ := exists_width_of_term hk
  have hr' := term_of_width (V := (V.extend _ hG).carrier) ⟨hVW hρ.mem, hρ.func, hρ.val⟩
  have hk' := term_of_width (V := (V.extend _ hG).carrier) ⟨hVW hκ.mem, hκ.func, hκ.val⟩
  have hR : Real (V.extend _ hG).carrier (realSet G) := realSet_mem hG
  have hB : Real (V.extend _ hG).carrier {n | ∀ i ∈ realSet G, r n ≤ i → k n ≤ i} :=
    STerm.real (by rdef [Term.at hr', Term.at hk'])
  obtain ⟨A, hA, h | h⟩ := hgen _ hB (st_subset _)
  · refine ⟨A, hA, fun n hn ↦ ?_⟩
    obtain ⟨m, hm, he⟩ := mem_st.mp (h hn)
    exact zfNat_injective he ▸ hm
  · obtain ⟨hAV, hAω, hAi⟩ := hU A hA
    obtain ⟨n, hn, hgap⟩ := exists_gap hG (A := rd ℕ A) (real_rd hAV) (fun m ↦ by
      obtain ⟨x, hx, hmx⟩ := hAi _ (zfNat_mem_omega m)
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp (hAω hx)
      exact ⟨n, hx, (zfNat_mem_iff.mp hmx).le⟩) hr hk hrg
    exact (ZFSet.notMem_empty (zfNat n)
      (h ▸ ZFSet.mem_inter.mpr ⟨hn, mem_st.mpr ⟨n, hgap, rfl⟩⟩)).elim

/-- **The extension by the forcing with big families has the Laver property modulo every
ultrafilter of the ground model which generates an ultrafilter in the extension.** -/
theorem localizesMod_fmPoset {L : Set ZFSet.{u}} [TransitiveModel L] (hLV : L ⊆ V.carrier)
    (hG : IsGeneric (fmPoset V.carrier) G)
    (hU : ∀ A ∈ U, A ∈ V.carrier ∧ IsInfiniteSubOmega A)
    (hgen : Generates (V.extend _ hG).carrier U) :
    LocalizesMod U L V.carrier (V.extend _ hG).carrier := by
  classical
  intro c γ hc hg h1 X hX F hF hFX hFin f hf hfun hfF
  have hVW : V.carrier ⊆ (V.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  obtain ⟨r, ρ, hr, hrg, hrc⟩ := hc.exists_log hg h1
  have hr' := term_of_width (V := V.carrier) ⟨hLV hr.mem, hr.func, hr.val⟩
  have hXV := hLV hX
  -- number the elements of `F`
  have hFc : IsCountableIn V.carrier F :=
    CccPrecaliber.isCountableIn_of_cover (R := fun n z ↦ ∃ y ∈ X, z = ZFSet.pair n y) omega_mem hF
      isCountableIn_omega (by zfdef) (fun n hn ↦ by
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
        have hnV : zfNat.{u} n ∈ V.carrier := trans omega_mem hn
        refine isCountableIn_of_finite (sep_mem_of_definable (by zfdef) hF)
          (((hFin n).image (ZFSet.pair (zfNat n))).subset fun z hz ↦ ?_)
        obtain ⟨hzF, y, -, rfl⟩ := ZFSet.mem_sep.mp hz
        exact ⟨y, hzF, rfl⟩) fun z hz ↦ by
      obtain ⟨n, hn, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hFX hz)
      exact ⟨n, hn, y, hy, rfl⟩
  obtain ⟨h, hh, hhf, hinj⟩ := hFc
  have hval {z : ZFSet.{u}} (hz : z ∈ F) : ∃ i : ℕ, ZFSet.pair z (zfNat i) ∈ h := by
    obtain ⟨i, hi⟩ := mem_omega_iff.mp (apply_mem_codomain hhf hz)
    exact ⟨i, hi ▸ pair_apply_mem (isFunction_of_isFunc hhf) ((dom_eq_of_isFunc hhf).symm ▸ hz)⟩
  have huniq {z a b : ZFSet.{u}} (ha : ZFSet.pair z a ∈ h) (hb : ZFSet.pair z b ∈ h) : a = b :=
    (isFunction_of_isFunc hhf).2 _ _ _ ha hb
  have hinj' {z z' a : ZFSet.{u}} (ha : ZFSet.pair z a ∈ h) (hb : ZFSet.pair z' a ∈ h) :
      z = z' :=
    hinj z (ZFSet.pair_mem_prod.mp (hhf.1 ha)).1 z' (ZFSet.pair_mem_prod.mp (hhf.1 hb)).1 a
      (ZFSet.pair_mem_prod.mp (hhf.1 ha)).2 ha hb
  let C (n : ℕ) : Set ℕ := {i | ∃ y ∈ X, ZFSet.pair (zfNat n) y ∈ F ∧
    ZFSet.pair (ZFSet.pair (zfNat n) y) (zfNat i) ∈ h}
  have hC : DefinablePred V.carrier (fun ρ ↦ de ℕ (ρ 0) ∈ C (de ℕ (ρ 1))) :=
    numbers₂ (R := fun i n ↦ ∃ y ∈ X, ZFSet.pair n y ∈ F ∧ ZFSet.pair (ZFSet.pair n y) i ∈ h)
      (by zfdef)
  have hCb (n : ℕ) : ∃ l, ∀ i ∈ C n, i < l := by
    have hfin : (C n).Finite := by
      choose! e he using fun y (hy : y ∈ slice F n) ↦ hval hy
      refine ((hFin n).image e).subset ?_
      rintro i ⟨y, -, hyF, hi⟩
      exact ⟨y, hyF, zfNat_injective (huniq (he y hyF) hi)⟩
    obtain ⟨l, hl⟩ := exists_bound hfin.toFinset
    exact ⟨l, fun i hi ↦ hl i (hfin.mem_toFinset.mpr hi)⟩
  obtain ⟨l, hl, hld⟩ : ∃ l : ℕ → ℕ, (∀ n, ∀ i ∈ C n, i < l n) ∧
      Term V.carrier (fun ρ ↦ l (de ℕ (ρ 0))) := by
    refine ⟨fun n ↦ sInf {l | ∀ i ∈ C n, i < l}, fun n ↦
      Nat.sInf_mem (s := {l | ∀ i ∈ C n, i < l}) (hCb n), ?_⟩
    have h1 : DefinablePred V.carrier (fun ρ ↦ ∀ i ∈ C (de ℕ (ρ 1)), i < de ℕ (ρ 0)) := by
      have h2 : DefinablePred V.carrier (fun ρ ↦ de ℕ (ρ 0) ∈ C (de ℕ (ρ 2))) :=
        (hC.reindex (fun | 0 => 0 | _ => 2)).of_iff fun _ _ ↦ Iff.rfl
      rdef [h2]
    have h2 : DefinablePred V.carrier (fun ρ ↦ ∀ i ∈ C (de ℕ (ρ 2)), i < de ℕ (ρ 0)) :=
      (h1.reindex (fun | 0 => 0 | _ => 2)).of_iff fun _ _ ↦ Iff.rfl
    have h3 : DefinablePred V.carrier (fun ρ ↦ (∀ i ∈ C (de ℕ (ρ 1)), i < de ℕ (ρ 0)) ∧
        ∀ y, (∀ i ∈ C (de ℕ (ρ 1)), i < y) → de ℕ (ρ 0) ≤ y) := by rdef [h1, h2]
    refine h3.of_iff fun ρ _ ↦ ⟨fun h ↦ ?_, fun he ↦ ?_⟩
    · exact le_antisymm (h.2 _ (Nat.sInf_mem (s := {l | ∀ i ∈ C _, i < l}) (hCb _)))
        (Nat.sInf_le h.1)
    · change de ℕ (ρ 0) = sInf _ at he
      rw [he]
      exact ⟨Nat.sInf_mem (s := {l | ∀ i ∈ C _, i < l}) (hCb _), fun y hy ↦ Nat.sInf_le hy⟩
  -- the real coding `f` and its stable reading
  let x := ZFSet.sep (fun i ↦ ∃ z ∈ f, ZFSet.pair z i ∈ h) ZFSet.omega
  have hx : x ∈ (V.extend _ hG).carrier := by
    have := hVW hh
    exact sep_mem_of_definable (by zfdef) omega_mem
  obtain ⟨u, k, hu, hk, hread⟩ := exists_reading hG hx
  obtain ⟨A, hA, hgap⟩ := exists_gaps hG hU hgen (r := r) (k := fun n ↦ k (r n) (l n)) hr'
    (Term.app2 (F := k) hk hr' hld) hrg
  have hAV := (hU A hA).1
  let D (n i : ℕ) : Prop := ∃ s : Finset ℕ, (∀ j ∈ s, j < r n) ∧ i ∈ u s ∧
    ∀ i' ∈ C n, i' ∈ u s → i ≤ i'
  have hD : DefinablePred V.carrier (fun ρ ↦ D (de ℕ (ρ 0)) (de ℕ (ρ 1))) := by
    have h1 : DefinablePred V.carrier (fun ρ ↦ de ℕ (ρ 0) ∈ C (de ℕ (ρ 2))) :=
      (hC.reindex (fun | 0 => 0 | _ => 2)).of_iff fun _ _ ↦ Iff.rfl
    have h2 : DefinablePred V.carrier (fun ρ ↦ de ℕ (ρ 2) ∈ u (de (Finset ℕ) (ρ 0))) :=
      (hu.reindex (fun | 0 => 2 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
    unfold D
    rdef [h1, h2, hu, Term.at hr']
  have hD' : DefinablePred V.carrier (fun ρ ↦ D (de ℕ (ρ 1)) (de ℕ (ρ 0))) :=
    (hD.reindex (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
  let S := ZFSet.pairSep (fun n y ↦ ZFSet.pair n y ∈ F ∧ (n ∉ A ∨ ∃ i ∈ ZFSet.omega.{u},
    ZFSet.pair (ZFSet.pair n y) i ∈ h ∧ D (de ℕ n) (de ℕ i))) ZFSet.omega X
  have hS : S ∈ V.carrier := pairSep_mem (by zfdef [hD']) omega_mem hXV
  have hde (n : ℕ) : de ℕ (zfNat.{u} n) = n := de_en (α := ℕ) n
  refine ⟨S, ⟨hS, fun z hz ↦ ?_, A, hA, fun n hn ↦ ?_⟩, fun z hz ↦ ?_⟩
  · obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
  · let E (s : Finset ℕ) : Set ZFSet.{u} := {y | ∃ i : ℕ, y ∈ X ∧ ZFSet.pair (zfNat n) y ∈ F ∧
      ZFSet.pair (ZFSet.pair (zfNat n) y) (zfNat i) ∈ h ∧ i ∈ u s ∧ ∀ i' ∈ C n, i' ∈ u s → i ≤ i'}
    have hsub : slice S n ⊆ ⋃ s ∈ (Finset.range (r n)).powerset, E s := fun y hy ↦ by
      obtain ⟨n', -, y', hy', he, hyF, hy⟩ := ZFSet.mem_pairSep.mp hy
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨i, hi, hih, s, hs, his, hmin⟩ := hy.resolve_left fun h ↦ h hn
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      rw [hde] at his hmin hs
      rw [hde] at hmin
      exact Set.mem_biUnion (x := s) (Finset.mem_coe.mpr (Finset.mem_powerset.mpr fun j hj ↦
        Finset.mem_range.mpr (hs j hj))) ⟨i, hy', hyF, hih, his, hmin⟩
    refine (Set.encard_le_encard hsub).trans ((encard_biUnion_le _ _ (d := 1)
      fun s _ ↦ ?_).trans ?_)
    · refine Set.encard_le_one_iff.mpr ?_
      rintro y y' ⟨i, hy, hyF, hi, his, hmin⟩ ⟨i', hy', hyF', hi', his', hmin'⟩
      obtain rfl : i = i' := le_antisymm (hmin i' ⟨y', hy', hyF', hi'⟩ his')
        (hmin' i ⟨y, hy, hyF, hi⟩ his)
      exact (ZFSet.pair_inj.mp (hinj' hi hi')).2
    · rw [Finset.card_powerset, Finset.card_range, mul_one]
      exact_mod_cast hrc n
  · obtain ⟨n, hn, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hfun.1 hz)
    refine ZFSet.mem_pairSep.mpr ⟨n, hn, y, hy, rfl, hfF hz, or_iff_not_imp_left.mpr fun hnA ↦ ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨i, hi⟩ := hval (hfF hz)
    let s := (Finset.range (r n)).filter (· ∈ realSet G)
    have hread := hread (r n) (l n) (hgap n (not_not.mp hnA)) s fun j ↦ by
      rw [Finset.mem_filter, Finset.mem_range, and_comm]
    refine ⟨_, zfNat_mem_omega i, hi, s, fun j hj ↦ ?_, ?_, fun i' hi' his' ↦ ?_⟩
    · rw [hde]
      exact Finset.mem_range.mp (Finset.mem_filter.mp hj).1
    · rw [hde]
      exact (hread i (hl n i ⟨y, hy, hfF hz, hi⟩)).mp
        (ZFSet.mem_sep.mpr ⟨zfNat_mem_omega i, _, hz, hi⟩)
    · rw [hde] at hi' ⊢
      obtain ⟨-, z, hzf, hzi⟩ := ZFSet.mem_sep.mp ((hread i' (hl n i' hi')).mpr his')
      obtain ⟨y', -, -, hy'⟩ := hi'
      obtain rfl := hinj' hzi hy'
      obtain ⟨w, -, hw⟩ := hfun.2 _ hn
      obtain rfl := (hw _ hz).trans (hw _ hzf).symm
      exact (zfNat_injective (huniq hi hy')).le

end TopologyByExample.Forcing.FilterMiller
