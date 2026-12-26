/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomTreeIteration.Labels
public import TopologyByExample.Forcing.GenericLSpace.Generic
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.SouslinFree.Catch

/-!
# The poset of finite trees keeps catching with labels

Let `r` be a relation on `ω₁ × I` whose rows catch a family `E` of subsets of `I`, with labels in
`Z` and neighbourhoods in `F`, where `I × F` is countable. This remains true after forcing with the
poset of finite trees of nodes.

Let `K` be a countable elementary submodel of height `δ`. The part below `δ` of a condition with the
level `δ` determines which members of `K` are compatible with it. There are only countably many such
parts. So it is enough to consider the pairs which are forced into a named set by conditions with
one part below `δ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.GenericLSpace

open TransitiveModel FiniteTrees PPointLimit TreePoset PartitionTight SubOstaszewski
  CanjarIteration

section Ground

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Z F I r E D : ZFSet.{u}}

/-- The condition `q` puts a pair whose row contains `i` and whose label avoids `O` into the set
named by `D`. -/
private def PutsAt (W Z r D i O q : ZFSet.{u}) : Prop :=
  ∃ ξ ∈ W, ∃ y ∈ Z, ZFSet.pair q (ZFSet.pair ξ y) ∈ D ∧ ZFSet.pair ξ i ∈ r ∧ ∀ n ∈ O, n ∉ y

/-- The condition `q` forces the set named by `D` to catch `E`. -/
private def CoversP (P R W Z F r E D q : ZFSet.{u}) : Prop :=
  ∃ η ∈ W, ∃ y ∈ Z, ZFSet.pair q (ZFSet.pair η y) ∈ D ∧ ∃ e ∈ E, ∀ O ∈ F, (∀ n ∈ O, n ∉ y) →
    ∀ i ∈ e, ∀ q' ∈ P, ZFSet.pair q' q ∈ R → ∃ ρ ∈ P, ZFSet.pair ρ q' ∈ R ∧ PutsAt W Z r D i O ρ

/-- The condition `q` forces the indices in the set named by `D` to be bounded. -/
private def BoundsP (P R W Z D q : ZFSet.{u}) : Prop :=
  ∃ γ ∈ W, ∀ ζ ∈ P, ZFSet.pair ζ q ∈ R → ∀ ξ ∈ W, ∀ y ∈ Z, ZFSet.pair ζ (ZFSet.pair ξ y) ∈ D → γ ∉ ξ

/-- The set `a` is the part of `ζ` below the level `δ`. -/
private def PartOf (N δ a ζ : ZFSet.{u}) : Prop :=
  ∀ u ∈ N, ∀ v ∈ N, ZFSet.pair u v ∈ a ↔
    ZFSet.pair u v ∈ ζ ∧ ∃ x ∈ δ, ∃ n ∈ ZFSet.omega.{u}, u = ZFSet.pair x n

private theorem partOf_iff {a ζ : ZFSet.{u}} {δ : Lev V} :
    PartOf (nodes V) (lev δ) a ζ ↔ Rel (V := V) a = below (Rel ζ) δ := by
  have hu (u : Lev V × ℕ) : (∃ x ∈ lev δ, ∃ n ∈ ZFSet.omega.{u}, code u = ZFSet.pair x n) ↔
      u.1 < δ := by
    obtain ⟨d, n⟩ := u
    rw [code_eq]
    refine ⟨fun ⟨x, hx, m, _, he⟩ ↦ ?_, fun h ↦ ⟨_, lev_mem_lev.mpr h, _, zfNat_mem_omega n, rfl⟩⟩
    obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp he
    exact lev_mem_lev.mp hx
  constructor
  · intro h
    ext u v
    exact (h _ (code_mem u) _ (code_mem v)).trans (and_congr Iff.rfl (hu u))
  · intro h u hu' v hv'
    obtain ⟨u, rfl⟩ := exists_code hu'
    obtain ⟨v, rfl⟩ := exists_code hv'
    exact (iff_of_eq (congrFun₂ h u v)).trans (and_congr Iff.rfl (hu u).symm)

/-- Densely many conditions decide the name in one of the two ways. -/
private theorem exists_coversP_or_boundsP (hZ : Z ∈ V) (hF : F ∈ V) (hI : I ∈ V)
    (hIc : IsCountableIn V (ZFSet.prod I F)) (hr : r ∈ V) (hEI : ∀ e ∈ E, e ⊆ I)
    (hD : IsFamily (treePoset V) (ZFSet.prod (aleph1In V) Z) D)
    (h : CatchesLabelled (aleph1In V) Z F r E V) {p₀ : ZFSet.{u}} (hp₀ : p₀ ∈ (treePoset V).P) :
    ∃ q, (treePoset V).Le q p₀ ∧
      (CoversP (treePoset V).P (treePoset V).le (aleph1In V) Z F r E D q ∨
        BoundsP (treePoset V).P (treePoset V).le (aleph1In V) Z D q) := by
  by_cases hno : BoundsP (treePoset V).P (treePoset V).le (aleph1In V) Z D p₀
  · exact ⟨p₀, .refl hp₀, .inr hno⟩
  have hW := aleph1In_mem (M := V)
  have hIF := prod_mem hI hF
  obtain ⟨θ, K, δ, hK, hl⟩ := exists_good (V := V) [D, r, Z, aleph1In V, ZFSet.prod I F] (by
    simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
    exact ⟨hD.mem, hr, hZ, hW, hIF⟩)
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hl
  obtain ⟨hDK, hrK, hZK, hWK, hIFK⟩ := hl
  have hP := (treePoset V).P_mem
  have hle := (treePoset V).le_mem
  have hDV := hD.mem
  have hN := nodes_mem (V := V)
  have hδV := trans hW (lev_mem δ)
  have hp₀V := trans hP hp₀
  have hKV : K ∈ V := hK.model.elem.1
  have hω := omega_mem (M := V)
  -- the pairs forced by conditions with the part `a` below `δ`
  let Q (a ξ y : ZFSet.{u}) : Prop := ∃ ζ ∈ (treePoset V).P, ZFSet.pair ζ p₀ ∈ (treePoset V).le ∧
    ZFSet.pair ζ (ZFSet.pair ξ y) ∈ D ∧ (∃ n ∈ ZFSet.omega.{u}, NodeIn ζ (lev δ) n) ∧
      ZFSet.pair ζ a ∈ (treePoset V).le ∧ PartOf (nodes V) (lev δ) a ζ
  -- each forced pair is forced by a condition with the level `δ`
  have hall {ζ ξ y : ZFSet.{u}} (hζ : (treePoset V).Le ζ p₀)
      (hζD : ZFSet.pair ζ (ZFSet.pair ξ y) ∈ D) : ∃ a ∈ K, Q a ξ y := by
    obtain ⟨t, htζ, ⟨n, hn⟩, -⟩ := exists_level_le hζ.mem_left δ
    obtain ⟨a, hta, ha⟩ := exists_part htζ.mem_left hK.bot_lt
    have haP := (treePoset_le.mp hta).2.1
    refine ⟨a, mem_model hK.model hK.height hK.poset (mem_treePoset.mp haP).1 fun {u v} huv ↦ ?_,
      t, htζ.mem_left, htζ.trans hζ, hD.down hζD htζ, ⟨_, zfNat_mem_omega n, nodeIn_iff.mpr hn⟩,
        hta, partOf_iff.mpr ha⟩
    have ht := isTree haP
    have h1 := ht.left huv
    have h2 := ht.right huv
    rw [ha] at h1 h2
    exact ⟨h1.2, h2.2⟩
  let A := ZFSet.sep (fun ξ ↦ ∃ y ∈ Z, ∃ ζ ∈ (treePoset V).P,
    ZFSet.pair ζ p₀ ∈ (treePoset V).le ∧ ZFSet.pair ζ (ZFSet.pair ξ y) ∈ D) (aleph1In V)
  have hA : A ∈ V := sep_mem' hW (by definable_terms)
  obtain ⟨a, haK, hau⟩ := exists_unbounded_piece (N := V) hKV hK.model.elem.2.1 hA
    (R := fun a ξ ↦ ∃ y ∈ Z, Q a ξ y) (by
      unfold Q PartOf NodeIn Definable2
      definable_terms) (fun β hβ ↦ by
      by_contra! hb
      exact hno ⟨β, hβ, fun ζ hζ hle ξ hξ y hy h ↦
        hb ξ (ZFSet.mem_sep.mpr ⟨hξ, y, hy, ζ, hζ, hle, h⟩)⟩) ZFSet.sep_subset fun ξ hξ ↦ by
      obtain ⟨-, y, hy, ζ, -, h1, h2⟩ := ZFSet.mem_sep.mp hξ
      obtain ⟨a, ha, h⟩ := hall h1 h2
      exact ⟨a, ha, y, hy, h⟩
  have haV := trans hKV haK
  let Y := ZFSet.pairSep (fun ξ y ↦ Q a ξ y) (aleph1In V) Z
  have hY : Y ∈ V := pairSep_mem (by
    unfold Q PartOf NodeIn Definable2
    definable_terms) hW hZ
  obtain ⟨η, y, hηy, e, he, hcov⟩ := h Y hY (fun z hz ↦ by
    obtain ⟨ξ, hξ, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, hy⟩) fun β hβ ↦ by
      obtain ⟨ξ, hξ, ⟨y, hy, h⟩, hβξ⟩ := hau β hβ
      exact ⟨ξ, y, Filling.pair_mem_pairSep.mpr ⟨(ZFSet.mem_sep.mp hξ).1, hy, h⟩, hβξ⟩
  obtain ⟨hη, hy, p, hp, hpp, hpD, ⟨n, hn, hpn⟩, hpa, -⟩ := Filling.pair_mem_pairSep.mp hηy
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  have hpδ : IsLevel (Rel (V := V) p) δ := ⟨n, nodeIn_iff.mp hpn⟩
  refine ⟨p, hpp, .inl ⟨η, hη, y, hy, hpD, e, he, fun O hO ha i hi q hq hqp ↦ ?_⟩⟩
  have hiI := hEI e he hi
  have hc := hK.model.unpair (hK.model.countable_subset hIFK hIc
    (ZFSet.pair_mem_prod.mpr ⟨hiI, hO⟩))
  have hiK := hc.1
  have hOK := hc.2
  -- a member of the submodel which decides whether `i` is covered
  obtain ⟨b, hqb, hb⟩ := exists_part hq hK.bot_lt
  have hbP := (treePoset_le.mp hqb).2.1
  have hbK : b ∈ K := mem_model hK.model hK.height hK.poset (mem_treePoset.mp hbP).1
    fun {u v} huv ↦ by
      have ht := isTree hbP
      have h1 := ht.left huv
      have h2 := ht.right huv
      rw [hb] at h1 h2
      exact ⟨h1.2, h2.2⟩
  have hne : ∃ a, a ∈ K := ⟨_, hK.poset⟩
  have hPK := hK.poset
  have hleK := hK.order
  have hqa : (treePoset V).Le q a := ForcingPoset.Le.trans hqp hpa
  obtain ⟨s, hsK, hs, hsb, hsa, hsd⟩ := hK.exists_mem hK.poset
    (R := fun s ↦ ZFSet.pair s b ∈ (treePoset V).le ∧ ZFSet.pair s a ∈ (treePoset V).le ∧
      (PutsAt (aleph1In V) Z r D i O s ∨ ∀ ρ ∈ (treePoset V).P, ZFSet.pair ρ s ∈ (treePoset V).le →
        ¬ PutsAt (aleph1In V) Z r D i O ρ)) (by unfold PutsAt; bdef hne) (by
      by_cases h : ∃ ρ ∈ (treePoset V).P, ZFSet.pair ρ q ∈ (treePoset V).le ∧
          PutsAt (aleph1In V) Z r D i O ρ
      · obtain ⟨ρ, hρ, hρq, h⟩ := h
        exact ⟨ρ, hρ, ForcingPoset.Le.trans hρq hqb, ForcingPoset.Le.trans hρq hqa, .inl h⟩
      · exact ⟨q, hq, hqb, hqa, .inr fun ρ hρ h1 h2 ↦ h ⟨ρ, hρ, h1, h2⟩⟩)
  have hsδ (d : Lev V) (hd : IsLevel (Rel s) d) : d < δ :=
    level_lt hK.model hK.height hsK (mem_treePoset.mp hs).1 hd
  -- conditions with the level `δ` whose part below `δ` is extended by `s`
  have hcomp {t c : ZFSet.{u}} (ht : t ∈ (treePoset V).P) (htδ : IsLevel (Rel (V := V) t) δ)
      (hsc : (treePoset V).Le s c) (hc : Rel (V := V) c = below (Rel t) δ) :
      ∃ z, (treePoset V).Le z t ∧ (treePoset V).Le z s := by
    have hsr := (treePoset_le.mp hsc).2.2
    rw [hc] at hsr
    obtain ⟨g, hg, hgt, hgs, -⟩ := (isTree ht).exists_common (isTree hs) htδ hsr hsδ
      ⟨bot V, hK.bot_lt, isLevel_bot ht⟩ (ι := Empty) (ν := Empty.elim) (w := Empty.elim)
      (fun i ↦ i.elim) (fun i ↦ i.elim) fun i ↦ i.elim
    obtain ⟨z, hzt, rfl⟩ := exists_le ht hg hgt
    exact ⟨z, hzt, treePoset_le.mpr ⟨hzt.mem_left, hs, hgs⟩⟩
  have hdown {t s : ZFSet.{u}} (hts : (treePoset V).Le t s) :
      PutsAt (aleph1In V) Z r D i O s → PutsAt (aleph1In V) Z r D i O t :=
    fun ⟨ξ, hξ, y, hy, h, h'⟩ ↦ ⟨ξ, hξ, y, hy, hD.down h hts, h'⟩
  rcases hsd with hsd | hsd
  · obtain ⟨z, hzq, hzs⟩ := hcomp hq (hpδ.mono (treePoset_le.mp hqp).2.2.sub) hsb hb
    exact ⟨z, hzq.mem_left, hzq, hdown hzs hsd⟩
  · obtain ⟨ξ, y', hξY, hri, ha'⟩ := hcov O hO ha i hi
    obtain ⟨hξ, hy', ζ, hζ, -, hζD, ⟨m, hm, hζm⟩, -, hζa⟩ := Filling.pair_mem_pairSep.mp hξY
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨z, hzζ, hzs⟩ := hcomp hζ ⟨m, nodeIn_iff.mp hζm⟩ hsa (partOf_iff.mp hζa)
    exact (hsd z hzs.mem_left hzs ⟨ξ, hξ, y', hy', hD.down hζD hzζ, hri, ha'⟩).elim

end Ground

/-- **The poset of finite trees keeps catching with labels.** -/
theorem catchesLabelled_treePoset {M : CTM.{u}} {G : Set ZFSet.{u}} {Z F I r E : ZFSet.{u}}
    (hG : IsGeneric (treePoset M.carrier) G) (hZ : Z ∈ M.carrier) (hF : F ∈ M.carrier)
    (hI : I ∈ M.carrier) (hIc : IsCountableIn M.carrier (ZFSet.prod I F)) (hr : r ∈ M.carrier)
    (hE : E ∈ M.carrier) (hEI : ∀ e ∈ E, e ⊆ I)
    (h : CatchesLabelled (aleph1In M.carrier) Z F r E M.carrier) :
    CatchesLabelled (aleph1In M.carrier) Z F r E (M.extend _ hG).carrier := by
  intro Y hY hYs hu
  have hW := aleph1In_mem (M := M.carrier)
  obtain ⟨D, hD, hYD⟩ := exists_isFamily (prod_mem hW hZ) hG hY hYs
  have hP := (treePoset M.carrier).P_mem
  have hle := (treePoset M.carrier).le_mem
  have hDM := hD.mem
  obtain ⟨q, hqG, hq, -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun q ↦ CoversP (treePoset M.carrier).P (treePoset M.carrier).le (aleph1In M.carrier) Z F
      r E D q ∨ BoundsP (treePoset M.carrier).P (treePoset M.carrier).le (aleph1In M.carrier) Z D q)
    (by
      unfold CoversP BoundsP PutsAt Definable1
      definable_terms) fun p hp _ ↦ by
      obtain ⟨q, hqp, hq⟩ := exists_coversP_or_boundsP hZ hF hI hIc hr hEI hD h hp
      exact ⟨q, hqp.mem_left, hqp, hq⟩
  rcases hq with ⟨η, hη, y, hy, hqD, e, he, hq⟩ | ⟨γ, hγ, hq⟩
  swap
  · obtain ⟨ξ, y, hξy, hγξ⟩ := hu γ hγ
    obtain ⟨hξ, hy⟩ := ZFSet.pair_mem_prod.mp (hYs hξy)
    obtain ⟨p, hp, hpD⟩ := (hYD _).mp hξy
    obtain ⟨s, hs, hsq, hsp⟩ := hG.directed hqG hp
    exact (hq s (hG.subset hs) hsq ξ hξ y hy (hD.down hpD hsp) hγξ).elim
  refine ⟨η, y, (hYD _).mpr ⟨q, hqG, hqD⟩, e, he, fun O hO ha i hi ↦ ?_⟩
  have hiM := trans (trans hE he) hi
  have hOM := trans hF hO
  obtain ⟨ρ, hρG, ⟨ξ, -, y', -, hρD, h1, h2⟩, -⟩ := hG.meets_definable_denseBelow hqG
    (Q := PutsAt (aleph1In M.carrier) Z r D i O) (by
      unfold PutsAt Definable1
      definable_terms) fun t ht htq ↦ by
      obtain ⟨ρ, hρ, hρt, h⟩ := hq O hO ha i hi t ht htq
      exact ⟨ρ, hρ, hρt, h⟩
  exact ⟨ξ, y', (hYD _).mpr ⟨ρ, hρG, hρD⟩, h1, h2⟩

end TopologyByExample.Forcing.GenericLSpace
