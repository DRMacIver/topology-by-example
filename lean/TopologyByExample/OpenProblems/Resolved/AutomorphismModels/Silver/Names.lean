/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Unpredictable.Twin
public import TopologyByExample.OpenProblems.Resolved.AutomorphismModels.Silver.Cover
import TopologyByExample.Forcing.LaverHitting.Names
import TopologyByExample.Forcing.Unpredictable.Values
import TopologyByExample.Forcing.Unpredictable.Extend
import TopologyByExample.Forcing.DiamondModels.Flip
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionForcing.Slalom
import TopologyByExample.Forcing.QSetIteration.Truth

/-!
# Names for the image of the Silver real, and tables of names

Let `ξ` be a stage of a countable support iteration.

* `exists_coordName`: some name gives, for each generic filter, the filter at the coordinate `ξ`.
* `exists_imageName`: if `f` is a name over a later stage, then some name gives, for each generic
  filter, the image under the value of `f` of the set of natural numbers given by the filter at the
  coordinate `ξ`.
* `exists_nameRel`: for a countable set `N` in the ground model, one relation in the model of the
  stage `ξ` gives all sets of natural numbers which have names over the stage `ξ + 1` in `N`, for
  all generic filters of the iterand at `ξ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set

namespace TopologyByExample.Forcing.TrivialInPowerRows

open TransitiveModel PPointLimit PartitionForcing
open OpenProblems.Solutions.OcaTrivial
open FilterMiller hiding Ext
open LaverHitting.Successor (stage steps)

variable {M : CTM.{u}} {κ ξ α f : ZFSet.{u}} {S : CSIterSpec M κ} {hα : α ∈ insert κ κ}
  {hξ : ξ ∈ κ} {hs : insert ξ ξ ∈ insert κ κ} {K : Set ZFSet.{u}}

/-- The filter at a coordinate has a name. -/
theorem exists_coordName (hξ : ξ ∈ κ) (hξα : ξ ∈ α) :
    ∃ c ∈ M.carrier, IsName (P S hα).P c ∧
      ∀ H, IsGeneric (P S hα) H → ∀ T, T ∈ val H c ↔ T ∈ Unpredictable.coord H ξ := by
  have := M.model
  have hξi := ZFSet.mem_insert_of_mem κ hξ
  have hξs : ξ ⊆ α := (csIter_isOrdinal S hα).isTransitive ξ hξα
  have hPm := (P S hα).P_mem
  have hBm := (csIterStageQ M S hξ).B_mem
  have hξM : ξ ∈ M.carrier := csIter_mem_M S hξi
  refine ⟨ZFSet.pairSep (fun σ r ↦ ZFSet.pair ξ σ ∈ r) (csIterStageQ M S hξ).B (P S hα).P,
    pairSep_mem (by zfdef) hBm hPm, isName_iff.mpr fun w hw ↦ ?_, fun H hH T ↦ ?_⟩
  · obtain ⟨σ, hσ, r, hr, rfl, -⟩ := ZFSet.mem_pairSep.mp hw
    exact ⟨σ, r, rfl, hr, DiamondModels.isName_up
      (fun _ h ↦ Unpredictable.mem_mono hα hξs h) ((csIterStageQ M S hξ).B_names σ hσ)⟩
  · rw [mem_val]
    constructor
    · rintro ⟨σ, r, h, hrH, rfl⟩
      obtain ⟨σ', -, r', hr, he, h1⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨r, hrH, mem_dom.mpr ⟨σ, h1⟩,
        congrArg _ (apply_eq_of_mem ((mem_csIterP S hα).mp hr).2.1 h1)⟩
    · rintro ⟨r, hrH, hd, rfl⟩
      have hr := hH.subset hrH
      have h1 := (mem_csIterP S hα).mp hr
      exact ⟨apply r ξ, r, ZFSet.mem_pairSep.mpr ⟨_, (h1.2.2.2.2 ξ hξα hd).1, r, hr, rfl,
        pair_apply_mem h1.2.1 hd⟩, hrH, rfl⟩

/-- The set `x` consists of the numbers at which some member of `c` has the value `o`. -/
private def IsReal (x c w o : ZFSet.{u}) : Prop :=
  (∀ n ∈ x, n ∈ w ∧ ∃ T ∈ c, ZFSet.pair n o ∈ T) ∧ ∀ n ∈ w, (∃ T ∈ c, ZFSet.pair n o ∈ T) → n ∈ x

private theorem isReal_def (x c w o : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ IsReal (ρ x) (ρ c) (ρ w) (ρ o)) :=
  (PureDelta0.ball x ((PureDelta0.mem 0 (w + 1)).and
    (.bex (c + 1) (.pair_mem 1 (o + 2) 0)))).and
  (PureDelta0.ball w ((PureDelta0.bex (c + 1) (.pair_mem 1 (o + 2) 0)).imp (.mem 0 (x + 1))))

private theorem isReal_iff {H : Set ZFSet.{u}} {x c : ZFSet.{u}} (hc : ∀ T, T ∈ c ↔ T ∈ H) :
    IsReal x c ZFSet.omega (zfNat 1) ↔ x = st (real H) := by
  have key (n : ℕ) : (∃ T ∈ c, ZFSet.pair (zfNat n) (zfNat 1) ∈ T) ↔ n ∈ real H :=
    exists_congr fun T ↦ and_congr_left fun _ ↦ hc T
  constructor
  · rintro ⟨h1, h2⟩
    ext y
    rw [mem_st]
    constructor
    · intro hy
      obtain ⟨h3, h4⟩ := h1 y hy
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp h3
      exact ⟨n, (key n).mp h4, rfl⟩
    · rintro ⟨n, hn, rfl⟩
      exact h2 _ (zfNat_mem_omega n) ((key n).mpr hn)
  · rintro rfl
    refine ⟨fun y hy ↦ ?_, fun y hy h ↦ ?_⟩
    · obtain ⟨n, hn, rfl⟩ := mem_st.mp hy
      exact ⟨zfNat_mem_omega n, (key n).mpr hn⟩
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hy
      exact mem_st.mpr ⟨n, (key n).mp h, rfl⟩

/-- **A name for the image of the real of an iterand.** -/
theorem exists_imageName (hξ : ξ ∈ κ) (hξα : ξ ∈ α) (hf : f ∈ M.carrier)
    (hfn : IsName (P S hα).P f) :
    ∃ y ∈ M.carrier, IsName (P S hα).P y ∧ ∀ H, IsGeneric (P S hα) H → ∀ j : ℕ,
      j ∈ rd ℕ (val H y) ↔ ∃ w, ZFSet.pair (st (real (Unpredictable.coord H ξ))) w ∈ val H f ∧
        j ∈ rd ℕ w := by
  have := M.model
  obtain ⟨c, hc, hcn, hcv⟩ := exists_coordName (S := S) (hα := hα) hξ hξα
  have hT : PureFormula (fun V : Set ZFSet.{u} ↦ fun ρ ↦ ∃ x ∈ V, ∃ w ∈ V,
      IsReal x (ρ 3) (ρ 4) (ρ 5) ∧ ZFSet.pair x w ∈ ρ 2 ∧ ρ 0 ∈ w) :=
    .ex (.ex ((isReal_def 1 5 6 7).and
      ((PureDelta0.pair_mem 1 0 4).and (.mem 2 0))).toPureFormula)
  obtain ⟨E, hE, h1, h2⟩ := exists_forcing_relation M (P S hα) hT (Z := ZFSet.omega) omega_mem
    (names := [f, c]) (consts := [ZFSet.omega, zfNat 1]) (by simp [hf, hfn, hc, hcn])
    (by simp [omega_mem, trans omega_mem (zfNat_mem_omega 1)])
  have hPm := (P S hα).P_mem
  let Z := ZFSet.pairSep (fun e t ↦ ZFSet.pair t e ∈ E) ZFSet.omega (P S hα).P
  have hZ : Z ∈ M.carrier := pairSep_mem (by zfdef) omega_mem hPm
  obtain ⟨y, hy, hyn, hyv⟩ := Unpredictable.exists_set_name (P S hα) omega_mem hZ fun z hz ↦ by
    obtain ⟨e, he, t, ht, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨he, ht⟩
  refine ⟨y, hy, hyn, fun H hH j ↦ ?_⟩
  have := (M.extend _ hH).model
  have hfH : val H f ∈ (M.extend _ hH).carrier := ⟨f, hf, hfn, rfl⟩
  refine (hyv H hH (zfNat j)).trans ?_
  have h3 : (∃ t ∈ H, ZFSet.pair (zfNat j) t ∈ Z) ↔ ∃ t ∈ H, ZFSet.pair t (zfNat j) ∈ E := by
    refine exists_congr fun t ↦ and_congr_right fun ht ↦ ⟨fun h ↦ ?_, fun h ↦
      ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega j, t, hH.subset ht, rfl, h⟩⟩
    obtain ⟨_, -, _, -, he, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  rw [h3, ← h2 H hH _ (zfNat_mem_omega j)]
  change (∃ x ∈ (M.extend _ hH).carrier, ∃ w ∈ (M.extend _ hH).carrier,
    IsReal x (val H c) ZFSet.omega (zfNat 1) ∧ ZFSet.pair x w ∈ val H f ∧ zfNat j ∈ w) ↔ _
  constructor
  · rintro ⟨x, -, w, -, h4, h5, h6⟩
    obtain rfl := (isReal_iff (hcv H hH)).mp h4
    exact ⟨w, h5, h6⟩
  · rintro ⟨w, h5, h6⟩
    have h9 : ({st (real (Unpredictable.coord H ξ)), w} : ZFSet.{u}) ∈ (M.extend _ hH).carrier :=
      TransitiveModel.trans (TransitiveModel.trans hfH h5)
        (ZFSet.mem_pair.mpr (.inr rfl) : _ ∈ ({{_}, {_, _}} : ZFSet.{u}))
    have h7 := trans h9 (ZFSet.mem_pair.mpr (.inl rfl))
    have h8 := trans h9 (ZFSet.mem_pair.mpr (.inr rfl))
    exact ⟨_, h7, w, h8, (isReal_iff (hcv H hH)).mpr rfl, h5, h6⟩

/-- The set of natural numbers given by the filter at a coordinate belongs to the extension. -/
theorem real_coord_mem (hξ : ξ ∈ κ) (hξα : ξ ∈ α) {H : Set ZFSet.{u}}
    (hH : IsGeneric (P S hα) H) :
    Real (M.extend _ hH).carrier (real (Unpredictable.coord H ξ)) := by
  have := (M.extend _ hH).model
  obtain ⟨c, hc, hcn, hcv⟩ := exists_coordName (S := S) (hα := hα) hξ hξα
  have hcH : val H c ∈ (M.extend _ hH).carrier := ⟨c, hc, hcn, rfl⟩
  have h1 : zfNat.{u} 1 ∈ (M.extend _ hH).carrier := trans omega_mem (zfNat_mem_omega 1)
  have h := sep_mem_of_definable (M := (M.extend _ hH).carrier)
    (P := fun n ↦ ∃ T ∈ val H c, ZFSet.pair n (zfNat 1) ∈ T) (by zfdef) omega_mem
  change st _ ∈ _
  convert h using 1
  ext y
  rw [mem_st, ZFSet.mem_sep]
  have key (n : ℕ) : (∃ T ∈ val H c, ZFSet.pair (zfNat n) (zfNat 1) ∈ T) ↔
      n ∈ real (Unpredictable.coord H ξ) :=
    exists_congr fun T ↦ and_congr_left fun _ ↦ hcv H hH T
  constructor
  · rintro ⟨n, hn, rfl⟩
    exact ⟨zfNat_mem_omega n, (key n).mpr hn⟩
  · rintro ⟨hy, h⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hy
    exact ⟨n, (key n).mp h, rfl⟩

/-- The joint filter has the second filter at its last coordinate. -/
theorem coord_join (hK : IsGeneric (stage S hξ) K) {H : Set ZFSet.{u}}
    (hH : IsGeneric ((csIterStageQ M S hξ).eval hK) H) :
    Unpredictable.coord (RandomGuess.join S hs K H) ξ = H := by
  have hξi := ZFSet.mem_insert_of_mem κ hξ
  have hv {r : ZFSet.{u}} (hr : r ∈ (P S hs).P) (hd : ξ ∈ dom r) :
      val (RandomGuess.join S hs K H) (apply r ξ) = val K (apply r ξ) := by
    rw [← Unpredictable.val_upTo (hc := hξi) _
      (Unpredictable.coord_name hs (ZFSet.mem_insert ξ ξ) hr hd hξi).2]
    exact congrArg (val · _) (Unpredictable.upTo_join hs hK hH)
  ext T
  constructor
  · rintro ⟨r, hr, hd, rfl⟩
    rw [hv hr.1 hd]
    exact hr.2.2 hd
  · intro hT
    obtain ⟨r, hr, hd, hrK, -, he⟩ := RandomGuess.exists_realize hs hK hK.one_mem (hH.subset hT)
    exact ⟨r, ⟨hr, hrK, fun _ ↦ he ▸ hT⟩, hd, (hv hr hd).trans he⟩

/-- **A table for the names in a countable set.** One relation in the model of the stage `ξ` gives
the values of all names in `N` for sets of natural numbers, over the stage `ξ + 1`, for all generic
filters of the iterand at `ξ`. -/
theorem exists_nameRel (hs : insert ξ ξ ∈ insert κ κ) (hK : IsGeneric (stage S hξ) K)
    {N : ZFSet.{u}} (hN : N ∈ M.carrier) (hNc : IsCountableIn M.carrier N) :
    ∃ T : ℕ → ℕ → ZFSet.{u} → Prop, DefRel (M.extend _ hK).carrier T ∧
      ∀ τ ∈ N, IsName (P S hs).P τ → ∃ k, ∀ H, IsGeneric ((csIterStageQ M S hξ).eval hK) H →
        ∀ j, (∃ r ∈ H, T k j r) ↔ j ∈ rd ℕ (val (RandomGuess.join S hs K H) τ) := by
  have := M.model
  have := (M.extend _ hK).model
  have hξi := ZFSet.mem_insert_of_mem κ hξ
  have hξM := csIter_mem_M S hξi
  have hMW : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  rcases (isCountableIn_iff_empty_or_surj hN).mp hNc with rfl | ⟨g, hg, hgf, hgs⟩
  · exact ⟨fun _ _ _ ↦ False, (DefinablePred.prop' False).of_iff fun _ _ ↦ Iff.rfl,
      fun τ h ↦ (ZFSet.notMem_empty τ h).elim⟩
  -- the name of the last coordinates
  obtain ⟨θ, N', hm, hN'⟩ := PartitionForcing.exists_model (V := M.carrier)
    (xs := [ξ, (steps S hξ).P, (P S hs).P, (stage S hξ).one]) fun x hx ↦ by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl | rfl | rfl
      exacts [hξM, (steps S hξ).P_mem, (P S hs).P_mem, (stage S hξ).one_mem]
  obtain ⟨Y, hY, hYl⟩ := RandomGuess.exists_last (S := S) (hγ := hξ) (hs := hs)
    hm (hN' _ (by simp)) (hN' _ (by simp)) (hN' _ (by simp)) (hN' _ (by simp))
  have hYK : val K Y ∈ (M.extend _ hK).carrier := ⟨Y, hm.trans hY, hYl.name, rfl⟩
  -- the table of forced memberships
  have h1 := (P S hs).one_mem
  have hck := definable2_check h1
  have hF := definable3_forcesMem (P S hs)
  have hP := (P S hs).P_mem
  have hωω : ZFSet.prod ZFSet.omega ZFSet.omega ∈ M.carrier := prod_mem omega_mem omega_mem
  let R (p z : ZFSet.{u}) : Prop := ∃ k ∈ (ZFSet.omega : ZFSet.{u}),
    ∃ j ∈ (ZFSet.omega : ZFSet.{u}), z = ZFSet.pair k j ∧ ∃ τ ∈ N, ZFSet.pair k τ ∈ g ∧
      ∃ m ∈ M.carrier, m = check (P S hs).one j ∧ ForcesMem (P S hs) p m τ
  have hR : Definable2 M.carrier R := by zfdef [hck, hF]
  let A := ZFSet.pairSep R (P S hs).P (ZFSet.prod ZFSet.omega ZFSet.omega)
  have hA : A ∈ M.carrier := pairSep_mem hR hP hωω
  have hAi {p τ : ZFSet.{u}} {k j : ℕ} (hp : p ∈ (P S hs).P)
      (hτ : ZFSet.pair (zfNat k) τ ∈ g) : ZFSet.pair p (ZFSet.pair (zfNat k) (zfNat j)) ∈ A ↔
        ForcesMem (P S hs) p (check (P S hs).one (zfNat j)) τ := by
    constructor
    · intro h
      obtain ⟨_, -, _, -, he, k', -, j', -, hz, τ', -, hτ', _, -, rfl, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hz
      rwa [(isFunction_of_isFunc hgf).2 _ _ _ hτ hτ']
    · exact fun h ↦ ZFSet.mem_pairSep.mpr ⟨p, hp, _, ZFSet.pair_mem_prod.mpr
        ⟨zfNat_mem_omega k, zfNat_mem_omega j⟩, rfl, _, zfNat_mem_omega k, _, zfNat_mem_omega j,
          rfl, τ, (ZFSet.pair_mem_prod.mp (hgf.1 hτ)).2, hτ, _,
            check_mem h1 (trans omega_mem (zfNat_mem_omega j)), rfl, h⟩
  -- the conditions without last coordinate
  let k₀ := genericSet (stage S hξ) K
  have hk₀ : k₀ ∈ (M.extend _ hK).carrier := genericSet_mem_genericExtension _ hK.toIsFilter
  let D := ZFSet.sep (fun p ↦ ξ ∉ dom p ∧ ∃ u ∈ k₀, u = restrict p ξ) (P S hs).P
  have hPW := hMW hP
  have hξW := hMW hξM
  have hD : D ∈ (M.extend _ hK).carrier := sep_mem_of_definable (by zfdef) hPW
  have hDi {p : ZFSet.{u}} : p ∈ D ↔ p ∈ (P S hs).P ∧ ξ ∉ dom p ∧ restrict p ξ ∈ K := by
    rw [ZFSet.mem_sep]
    refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ ⟨?_, fun h ↦
      ⟨_, (mem_genericSet hK.subset).mpr h, rfl⟩⟩
    rintro ⟨_, h, rfl⟩
    exact (mem_genericSet hK.subset).mp h
  have hAW := hMW hA
  refine ⟨fun k j r ↦ ∃ p ∈ (P S hs).P, ZFSet.pair p (ZFSet.pair (zfNat k) (zfNat j)) ∈ A ∧
    (ZFSet.pair r p ∈ val K Y ∨ p ∈ D), ?_, fun τ hτ hτn ↦ ?_⟩
  · have hd : DefinablePred (M.extend _ hK).carrier (fun ρ : ℕ → ZFSet.{u} ↦
        ∃ k ∈ (ZFSet.omega : ZFSet.{u}), ∃ j ∈ (ZFSet.omega : ZFSet.{u}),
          de ℕ k = de ℕ (ρ 0) ∧ de ℕ j = de ℕ (ρ 1) ∧ ∃ p ∈ (P S hs).P,
            ZFSet.pair p (ZFSet.pair k j) ∈ A ∧ (ZFSet.pair (ρ 2) p ∈ val K Y ∨ p ∈ D)) := by
      have he : DefinablePred (M.extend _ hK).carrier (fun ρ : ℕ → ZFSet.{u} ↦
          de ℕ (ρ 1) = de ℕ (ρ 2)) := Term.eq (.ofDef (.var 1)) (.ofDef (.var 2))
      have he' : DefinablePred (M.extend _ hK).carrier (fun ρ : ℕ → ZFSet.{u} ↦
          de ℕ (ρ 0) = de ℕ (ρ 3)) := Term.eq (.ofDef (.var 0)) (.ofDef (.var 3))
      zfdef [he, he']
    refine hd.of_iff fun ρ _ ↦ ⟨?_, fun h ↦
      ⟨_, zfNat_mem_omega _, _, zfNat_mem_omega _, de_en (α := ℕ) _, de_en (α := ℕ) _, h⟩⟩
    rintro ⟨k, hk, j, hj, h3, h4, h⟩
    rw [← h3, ← h4]
    have h5 : zfNat (de ℕ k) = k := en_de (α := ℕ) hk
    have h6 : zfNat (de ℕ j) = j := en_de (α := ℕ) hj
    rwa [h5, h6]
  · obtain ⟨k, hk, hkτ⟩ := hgs τ hτ
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    refine ⟨k, fun H hH j ↦ ?_⟩
    have hJ := Unpredictable.join_generic hs hK hH
    have hjM : zfNat.{u} j ∈ M.carrier := trans omega_mem (zfNat_mem_omega j)
    have ht := truth_mem hJ (check_mem h1 hjM) (trans hN hτ)
      (isName_check (P S hs).one_mem_P _) hτn
    rw [val_check hJ.one_mem] at ht
    refine Iff.trans ?_ ht.symm
    constructor
    · rintro ⟨r, hr, p, hp, hpA, h⟩
      refine ⟨p, ?_, (hAi hp hkτ).mp hpA⟩
      rcases h with h | h
      · obtain ⟨p', hp', hd, hpK, he⟩ := (hYl.mem K hK _).mp h
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact ⟨hp, hpK, fun _ ↦ hr⟩
      · obtain ⟨-, hd, hpK⟩ := hDi.mp h
        exact ⟨hp, hpK, fun h ↦ (hd h).elim⟩
    · rintro ⟨p, ⟨hp, hpK, hpH⟩, hpj⟩
      by_cases hd : ξ ∈ dom p
      · exact ⟨_, hpH hd, p, hp, (hAi hp hkτ).mpr hpj,
          .inl ((hYl.mem K hK _).mpr ⟨p, hp, hd, hpK, rfl⟩)⟩
      · exact ⟨_, hH.one_mem, p, hp, (hAi hp hkτ).mpr hpj, .inr (hDi.mpr ⟨hp, hd, hpK⟩)⟩

end TopologyByExample.Forcing.TrivialInPowerRows
