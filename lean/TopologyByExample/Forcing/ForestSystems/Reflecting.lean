/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ForestSystems.Fusion
public import TopologyByExample.Forcing.ForestSystems.ReflectingFor
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Model.ChoiceRecursion
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.Model.Sections
import TopologyByExample.Forcing.QSetIteration.SeparatingPoset

/-!
# The poset of systems of nodes is reflecting

Let `T` be a thin tree. For all countable elementary submodels `K` which contain a suitable
parameter, the following holds. Let countably many tasks be given, each of which is an open set in
`K` of pairs of a system and an object. Below each system in `K` there is a system `q` such that for
each task finitely many settled systems in `K` are predense among the systems below `q` which touch
the task. If the families in `K` are only required to have members incomparable with a given finite
set, then this is true for all thin trees. So the poset is proper and gives bounding extensions.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver. It was adapted by Codex (OpenAI's AI model) under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

open TransitiveModel PPointLimit CccPrecaliber FilterMiller PartitionForcing.Different

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {T R O A S p q r a b c o ρ x y θ K X : ZFSet.{u}} {i j k n : ℕ}

/-- **Incomparable members in submodels.** Let a submodel contain a suitable parameter. Each family
in the submodel with a member `(o, ρ)`, where `ρ` is a finite set disjoint from the submodel, has a
member in the submodel whose finite set is incomparable with `ρ`. -/
theorem exists_copy_code (hT : IsThinTree V T R) (hO : O ∈ V) :
    ∃ B ∈ V, ∀ θ K, Model V θ K → B ∈ K → ∀ o, HasCopies V T R O K (· ∈ O) o := by
  have hTV := hT.mem
  have hRV := hT.rel_mem
  have hF := fin_mem hTV
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hOF := prod_mem hO hF
  have hPX := powersetIn_mem hOF
  have hPT := powersetIn_mem hTV
  have hωF := prod_mem hω hF
  have hFF := fin_mem hωF
  have hc := definable1_isCountableIn (M := V)
  -- a countable set which meets the members of a family
  obtain ⟨B₁, hB₁, h₁⟩ := exists_pick_code hPT (domains := [powersetIn V (ZFSet.prod O (fin V T)),
    ZFSet.omega]) (by simp [hPX, hω])
    (Φ := fun ν ↦ IsCountableIn V (ν 0) ∧ ∀ a ∈ fin V T, Sm V a (de ℕ (ν 2)) →
      (∃ o ∈ O, ZFSet.pair o a ∈ ν 1) → ∃ x ∈ a, x ∈ ν 0) (.and (hc.reindex fun _ ↦ 0)
        (by nddef [def_sm]))
  -- finitely many incomparable members
  obtain ⟨B₂, hB₂, h₂⟩ := exists_pick_code hFF (domains := [powersetIn V (ZFSet.prod O (fin V T)),
    ZFSet.omega]) (by simp [hPX, hω])
    (Φ := fun ν ↦ (∀ j : ℕ, j ≤ de ℕ (ν 2) → ∃ a ∈ fin V T, ZFSet.pair (zfNat j) a ∈ ν 0) ∧
      (∀ j : ℕ, ∀ a ∈ fin V T, ZFSet.pair (zfNat j) a ∈ ν 0 → ∃ o ∈ O, ZFSet.pair o a ∈ ν 1) ∧
        ∀ j : ℕ, ∀ k : ℕ, ∀ a ∈ fin V T, ∀ b ∈ fin V T, ZFSet.pair (zfNat j) a ∈ ν 0 →
          ZFSet.pair (zfNat k) b ∈ ν 0 → ¬ j = k → ∀ x ∈ a, ∀ y ∈ b,
            ZFSet.pair x y ∉ R ∧ ZFSet.pair y x ∉ R) (by nddef)
  refine ⟨ZFSet.pair (ZFSet.pair T R) (ZFSet.pair O (ZFSet.pair B₁ B₂)),
    pair_mem (pair_mem hTV hRV) (pair_mem hO (pair_mem hB₁ hB₂)),
      fun θ K hK hB o X hX hXs ρ hoX hρK ↦ ?_⟩
  obtain ⟨hTR, hB⟩ := hK.unpair hB
  obtain ⟨hTK, hRK⟩ := hK.unpair hTR
  obtain ⟨hOK, hB⟩ := hK.unpair hB
  obtain ⟨hB₁K, hB₂K⟩ := hK.unpair hB
  obtain ⟨ho, hρ⟩ := ZFSet.pair_mem_prod.mp (hXs hoX)
  obtain ⟨hρT, hρf⟩ := (mem_fin hTV).mp hρ
  have hXV := hK.trans hX
  have hX' : X ∈ powersetIn V (ZFSet.prod O (fin V T)) := (mem_powersetIn hOF).mpr ⟨hXV, hXs⟩
  let n := {x | x ∈ ρ}.encard.toNat
  have hn : {x | x ∈ ρ}.encard = n := (ENat.natCast_toNat hρf.encard_lt_top.ne).symm
  have hde (n : ℕ) : de ℕ (zfNat.{u} n) = n := nt_zfNat n
  have hxs : List.Forall₂ (fun x B ↦ x ∈ K ∧ x ∈ B) [X, zfNat n]
      [powersetIn V (ZFSet.prod O (fin V T)), ZFSet.omega] :=
    .cons ⟨hX, hX'⟩ (.cons ⟨zfNat_mem_submodel hK hTK n, zfNat_mem_omega n⟩ .nil)
  have hSm {a} (ha : a ∈ fin V T) : Sm V a n ↔ {x | x ∈ a}.encard ≤ n :=
    sm_iff (TransitiveModel.trans hF ha) ((mem_fin hTV).mp ha).2
  let Y := ZFSet.sep (fun a ↦ Sm V a n ∧ ∃ o ∈ O, ZFSet.pair o a ∈ X) (fin V T)
  have hY : Y ∈ V := sep_mem_of_definable (by unfold Definable1; nddef [def_sm]) hF
  have hmY {a} : a ∈ Y ↔ a ∈ fin V T ∧ {x | x ∈ a}.encard ≤ n ∧ ∃ o ∈ O, ZFSet.pair o a ∈ X :=
    ZFSet.mem_sep.trans (and_congr_right fun ha ↦ and_congr_left fun _ ↦ hSm ha)
  have hw : Wide V Y := by
    by_contra hw
    simp only [Wide, not_forall, not_exists, not_and, not_not] at hw
    obtain ⟨Q, hQ, hQc, hw⟩ := hw
    have hQT := inter_mem hQ hTV
    obtain ⟨Q', hQ'K, -, hQ'c, hQ'⟩ := h₁ θ K hK hB₁K _ hxs ⟨Q ∩ T, (mem_powersetIn hTV).mpr
      ⟨hQT, fun x hx ↦ (ZFSet.mem_inter.mp hx).2⟩, isCountableIn_of_subset hQT hQ
        (fun x hx ↦ (ZFSet.mem_inter.mp hx).1) hQc, fun a ha han hoa ↦ by
          change Sm V a (de ℕ (zfNat n)) at han
          rw [hde] at han
          obtain ⟨x, hx, hxQ⟩ := hw a (hmY.mpr ⟨ha, (hSm ha).mp han, hoa⟩)
          exact ⟨x, hx, ZFSet.mem_inter.mpr ⟨hxQ, ((mem_fin hTV).mp ha).1 hx⟩⟩⟩
    obtain ⟨x, hx, hxQ⟩ := hQ' ρ hρ (by
      change Sm V ρ (de ℕ (zfNat n))
      rw [hde]
      exact (hSm hρ).mpr hn.le) ⟨o, ho, hoX⟩
    exact hρK x hx (hK.countable_subset hQ'K hQ'c hxQ)
  obtain ⟨a, haY, haf⟩ := hT.exists_free (n := n) (k := n + 1) (fun _ ↦ Y) (fun _ ↦ hY)
    (fun _ ↦ hw) fun _ a ha ↦ ⟨((mem_fin hTV).mp (hmY.mp ha).1).1, (hmY.mp ha).2.1⟩
  obtain ⟨G₀, hG₀, hG₀f, hG₀e⟩ := exists_isFiniteIn_of_finite (M := V)
    (Set.finite_range fun j : Fin (n + 1) ↦ ZFSet.pair (zfNat j) (a j)) (by
      rintro _ ⟨j, rfl⟩
      exact pair_mem (TransitiveModel.trans hω (zfNat_mem_omega _))
        (TransitiveModel.trans hY (haY j)))
  have hG₀' {j b} (h : ZFSet.pair (zfNat j) b ∈ G₀) : ∃ i : Fin (n + 1), j = i ∧ b = a i := by
    obtain ⟨i, hi⟩ := (hG₀e _).mp h
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hi
    exact ⟨i, (zfNat_injective h1).symm, h2.symm⟩
  obtain ⟨G, hGK, hGF, hG₁, hG₂, hG₃⟩ := h₂ θ K hK hB₂K _ hxs ⟨G₀, (mem_fin hωF).mpr
    ⟨fun z hz ↦ by
      obtain ⟨j, rfl⟩ := (hG₀e z).mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, (hmY.mp (haY j)).1⟩,
      (Set.finite_range fun j : Fin (n + 1) ↦ ZFSet.pair (zfNat j) (a j)).subset
        fun z hz ↦ (hG₀e z).mp hz⟩, fun j hj ↦ by
      change j ≤ de ℕ (zfNat n) at hj
      rw [hde] at hj
      exact ⟨_, (hmY.mp (haY ⟨j, Nat.lt_succ_of_le hj⟩)).1,
        (hG₀e _).mpr ⟨⟨j, Nat.lt_succ_of_le hj⟩, rfl⟩⟩, fun j b _ hb ↦ by
      obtain ⟨i, -, rfl⟩ := hG₀' hb
      exact (hmY.mp (haY i)).2.2, fun j k b _ b' _ hb hb' hjk ↦ by
      obtain ⟨i, rfl, rfl⟩ := hG₀' hb
      obtain ⟨i', rfl, rfl⟩ := hG₀' hb'
      exact haf i i' fun h ↦ hjk (h ▸ rfl)⟩
  have hGs : G ⊆ K := hK.countable_subset hGK
    (isCountableIn_of_finite (hK.trans hGK) ((mem_fin hωF).mp hGF).2)
  have hG₁' (j : Fin (n + 1)) := hG₁ j (by
    change (j : ℕ) ≤ de ℕ (zfNat n)
    rw [hde]
    exact Nat.le_of_lt_succ j.isLt)
  choose d hdF hdG using hG₁'
  have hdK j : d j ∈ K := (hK.unpair (hGs (hdG j))).2
  obtain ⟨j, hj⟩ := hT.exists_free_of_card hρT hn.le d (fun j ↦ ((mem_fin hTV).mp (hdF j)).1)
    (fun i j hij ↦ hG₃ i j _ (hdF i) _ (hdF j) (hdG i) (hdG j) fun h ↦ hij (Fin.ext h))
    fun j x hx y hy hyx ↦ hρK y hy (by
      obtain ⟨hdT, hdf⟩ := (mem_fin hTV).mp (hdF j)
      have hxK := hK.countable_subset (hdK j) (isCountableIn_of_finite (hK.trans (hdK j)) hdf) hx
      exact hK.countable_subset (hK.sep hTK (P := fun y ↦ ZFSet.pair y x ∈ R)
        (PureDelta0.pair_mem 0 1 2) [x, R] (by simp [hxK, hRK]) fun _ _ ↦ Iff.rfl)
          (hT.below x (hdT hx)) (ZFSet.mem_sep.mpr ⟨hρT hy, hyx⟩))
  obtain ⟨o', ho', ho'O, ho'X⟩ := hK.witness hOK (P := fun o ↦ ZFSet.pair o (d j) ∈ X)
    (PureDelta0.pair_mem 0 1 2) [d j, X] (by simp [hdK, hX]) (fun _ _ ↦ Iff.rfl)
      (hG₂ j _ (hdF j) (hdG j))
  exact ⟨o', d j, ho'X, hK.pair ho' (hdK j), ho'O, hj⟩

/-- **The main theorem on systems of nodes.** Let `A` give for each `i` an open set of pairs of a
system and an object, and let `S` give a set of objects. Below each system in a suitable submodel
there is a system `q` such that for each `i` the following holds for a finite set `H` of systems in
the submodel which have an object in the set given by `S`. If a system below `q` has an object
for which the submodel has copies in the set given by `S`, then it is compatible with a member
of `H`. -/
theorem exists_master_with_domain (hT : IsThinTree V T R) (hne : ∃ x, x ∈ T)
    (hG : IsGuide V T R O θ K)
    (hA : A ∈ V) (hAK : ∀ i : ℕ, sectionOf A (zfNat i) ∈ K)
    (hAs : ∀ i : ℕ, sectionOf A (zfNat i) ⊆ ZFSet.prod (conds V T R) O)
    (hAd : ∀ (i : ℕ) r o r', ZFSet.pair (zfNat i) (ZFSet.pair r o) ∈ A → r' ∈ conds V T R →
      Below r' r → ZFSet.pair (zfNat i) (ZFSet.pair r' o) ∈ A)
    (hS : S ∈ V) (hp : p ∈ K) (hpC : p ∈ conds V T R) :
    ∃ q ∈ conds V T R, Below q p ∧ (∀ x, InDom q x ↔ x ∈ T ∧ x ∈ K) ∧ ∀ i : ℕ,
      ∃ H ∈ fin V (conds V T R), (∀ g ∈ H, g ∈ K ∧ g ∈ conds V T R ∧ ∃ o ∈ K,
        ZFSet.pair (zfNat i) o ∈ S ∧ ZFSet.pair (zfNat i) (ZFSet.pair g o) ∈ A) ∧
          ∀ r ∈ conds V T R, Below r q → ∀ o, ZFSet.pair (zfNat i) (ZFSet.pair r o) ∈ A →
            HasCopies V T R O K (fun o' ↦ ZFSet.pair (zfNat i) o' ∈ S) o → Compat V T R r H := by
  have hC := conds_mem hT.mem hT.rel_mem
  have hK := hG.model
  have hKV : K ∈ V := hK.elem.1
  let W := ZFSet.pairSep (fun i g ↦ g ∈ K ∧ ∃ o ∈ K, ZFSet.pair i o ∈ S ∧
    ZFSet.pair i (ZFSet.pair g o) ∈ A) ZFSet.omega (conds V T R)
  have hW : W ∈ V := pairSep_mem (by zfdef) omega_mem hC
  have hmW {i : ℕ} {g} : ZFSet.pair (zfNat i) g ∈ W ↔ g ∈ conds V T R ∧ g ∈ K ∧ ∃ o ∈ K,
      ZFSet.pair (zfNat i) o ∈ S ∧ ZFSet.pair (zfNat i) (ZFSet.pair g o) ∈ A :=
    pair_mem_sep₂.trans (and_iff_right (zfNat_mem_omega i))
  have hWs : IsSettledSet V T R K W := fun i g hg ↦ ⟨(hmW.mp hg).2.1, (hmW.mp hg).1⟩
  obtain ⟨q, hq, hqp, hqd, hqH⟩ := exists_fusion_with_domain hT hG hWs hW hp hpC hne
  refine ⟨q, hq, hqp, hqd, fun i ↦ ?_⟩
  obtain ⟨H, hH, hHW, h⟩ := hqH i
  refine ⟨H, hH, fun g hg ↦ ?_, fun r hr hrq o hro hco ↦ h r hr hrq
    fun p' hp' hp'C hrp k E a l F b hn hE hF ht haK ↦ ?_⟩
  · obtain ⟨h1, h2, h3⟩ := hmW.mp (hHW g hg)
    exact ⟨h2, h1, h3⟩
  · exact good_of_touch (S := fun o ↦ o ∈ K ∧ ZFSet.pair (zfNat i) o ∈ S) hT hG hWs hp' hp'C
      (hAK i) (hAs i) (fun r o r' h h' h'' ↦ mem_sectionOf.mpr
        (hAd i r o r' (mem_sectionOf.mp h) h' h''))
      (fun g hg o hgo hoS ↦ hmW.mpr ⟨(ZFSet.pair_mem_prod.mp (hAs i hgo)).1, hg, o, hoS.1, hoS.2,
        mem_sectionOf.mp hgo⟩) (fun X hX hXs ρ hρ hρK ↦ by
        obtain ⟨o', ρ', h1, h2, h3, h4⟩ := hco X hX hXs ρ hρ hρK
        exact ⟨o', ρ', h1, h2, ⟨(hK.unpair h2).1, h3⟩, h4⟩)
        hr (mem_sectionOf.mpr hro) hrp hn hE hF ht haK

/-- A master condition contains all points of the tree that belong to the submodel. -/
theorem exists_master (hT : IsThinTree V T R) (hne : ∃ x, x ∈ T) (hG : IsGuide V T R O θ K)
    (hA : A ∈ V) (hAK : ∀ i : ℕ, sectionOf A (zfNat i) ∈ K)
    (hAs : ∀ i : ℕ, sectionOf A (zfNat i) ⊆ ZFSet.prod (conds V T R) O)
    (hAd : ∀ (i : ℕ) r o r', ZFSet.pair (zfNat i) (ZFSet.pair r o) ∈ A → r' ∈ conds V T R →
      Below r' r → ZFSet.pair (zfNat i) (ZFSet.pair r' o) ∈ A)
    (hS : S ∈ V) (hp : p ∈ K) (hpC : p ∈ conds V T R) :
    ∃ q ∈ conds V T R, Below q p ∧ (∀ x ∈ T, x ∈ K → InDom q x) ∧ ∀ i : ℕ,
      ∃ H ∈ fin V (conds V T R), (∀ g ∈ H, g ∈ K ∧ g ∈ conds V T R ∧ ∃ o ∈ K,
        ZFSet.pair (zfNat i) o ∈ S ∧ ZFSet.pair (zfNat i) (ZFSet.pair g o) ∈ A) ∧
          ∀ r ∈ conds V T R, Below r q → ∀ o, ZFSet.pair (zfNat i) (ZFSet.pair r o) ∈ A →
            HasCopies V T R O K (fun o' ↦ ZFSet.pair (zfNat i) o' ∈ S) o → Compat V T R r H := by
  obtain ⟨q, hq, hbelow, hdom, htasks⟩ :=
    exists_master_with_domain hT hne hG hA hAK hAs hAd hS hp hpC
  exact ⟨q, hq, hbelow, fun x hx hxK ↦ (hdom x).mpr ⟨hx, hxK⟩, htasks⟩

/-- The poset of systems is reflecting, with the chosen condition covering exactly the points of
the tree that belong to the submodel. -/
theorem exists_reflectingFor_with_domain (hT : IsThinTree V T R) (hne : ∃ x, x ∈ T) :
    ∃ c ∈ V, ReflectingForWith V (sysPoset hT.mem hT.rel_mem) c
      (fun K q ↦ ∀ x, InDom q x ↔ x ∈ T ∧ x ∈ K) := by
  have hC := conds_mem hT.mem hT.rel_mem
  let O : ZFSet.{u} := {∅}
  have hO : O ∈ V := singleton_mem (empty_mem V)
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  obtain ⟨B₁, hB₁, h₁⟩ := exists_guide hT.mem hT.rel_mem hO
  obtain ⟨B₂, hB₂, h₂⟩ := exists_copy_code hT hO
  refine ⟨ZFSet.pair O (ZFSet.pair B₁ B₂), pair_mem hO (pair_mem hB₁ hB₂),
    fun θ K hK hB hP hL D hD hDK hDP hDo hDd p hp hpP ↦ ?_⟩
  obtain ⟨hOK, hB⟩ := hK.unpair hB
  obtain ⟨hB₁K, hB₂K⟩ := hK.unpair hB
  have hemp : ∅ ∈ O := ZFSet.mem_singleton.mpr rfl
  let A := ZFSet.sep (fun z ↦ ∃ i ∈ ZFSet.omega.{u}, ∃ r ∈ conds V T R,
    z = ZFSet.pair i (ZFSet.pair r ∅) ∧ ZFSet.pair i r ∈ D)
      (ZFSet.prod ZFSet.omega (ZFSet.prod (conds V T R) O))
  have h0 := empty_mem V
  have hA : A ∈ V := sep_mem_of_definable (by zfdef) (prod_mem hω (prod_mem hC hO))
  have hmA {i : ℕ} {r o} : ZFSet.pair (zfNat i) (ZFSet.pair r o) ∈ A ↔
      r ∈ conds V T R ∧ o = ∅ ∧ ZFSet.pair (zfNat i) r ∈ D := by
    refine ZFSet.mem_sep.trans ⟨?_, ?_⟩
    · rintro ⟨-, i', -, r', hr', he, h⟩
      obtain ⟨hi, he⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hr', rfl, hi ▸ h⟩
    · rintro ⟨hr, rfl, h⟩
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, ZFSet.pair_mem_prod.mpr ⟨hr, hemp⟩⟩,
        _, zfNat_mem_omega i, r, hr, rfl, h⟩
  have hsec i : sectionOf A (zfNat i) = ZFSet.prod (sectionOf D (zfNat i)) O := by
    ext z
    rw [mem_sectionOf]
    constructor
    · intro h
      obtain ⟨r, -, o, ho, rfl⟩ := ZFSet.mem_prod.mp
        (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp h).1).2
      exact ZFSet.pair_mem_prod.mpr ⟨mem_sectionOf.mpr (hmA.mp h).2.2, ho⟩
    · intro h
      obtain ⟨r, hr, o, ho, rfl⟩ := ZFSet.mem_prod.mp h
      exact hmA.mpr ⟨hDP _ r (mem_sectionOf.mp hr), ZFSet.mem_singleton.mp ho, mem_sectionOf.mp hr⟩
  obtain ⟨q, hq, hqp, hqdom, hqH⟩ := exists_master_with_domain
    (S := ZFSet.prod ZFSet.omega O) hT hne
    (h₁ θ K hK hB₁K) hA (fun i ↦ hsec i ▸ hK.prod_mem (hDK i) hOK)
    (fun i ↦ hsec i ▸ fun z hz ↦ by
      obtain ⟨r, hr, o, ho, rfl⟩ := ZFSet.mem_prod.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hDP _ r (mem_sectionOf.mp hr), ho⟩)
    (fun i r o r' h hr' hrr ↦ by
      obtain ⟨hr, ho, h⟩ := hmA.mp h
      exact hmA.mpr ⟨hr', ho, hDo _ r r' h (sysPoset_le.mpr ⟨hr', hr, hrr⟩)⟩)
    (prod_mem hω hO) hp hpP
  have hF := fin_mem hC
  -- choose the finite sets in the model
  let Q (k y : ZFSet.{u}) : Prop := (∀ g ∈ y, g ∈ K ∧ ZFSet.pair k g ∈ D) ∧
    ∀ r ∈ conds V T R, Below r q → ZFSet.pair k r ∈ D → Compat V T R r y
  have hQ i : ∃ y ∈ fin V (conds V T R), Q (zfNat i) y := by
    obtain ⟨H, hH, hHK, h⟩ := hqH i
    refine ⟨H, hH, fun g hg ↦ ?_, fun r hr hrq hrD ↦ h r hr hrq ∅ (hmA.mpr ⟨hr, rfl, hrD⟩) ?_⟩
    · obtain ⟨h1, -, o, -, -, h2⟩ := hHK g hg
      exact ⟨h1, (hmA.mp h2).2.2⟩
    · intro X hX hXs ρ hρ hρK
      obtain ⟨o', ρ', h1, h2, h3, h4⟩ := h₂ θ K hK hB₂K ∅ X hX hXs ρ hρ hρK
      exact ⟨o', ρ', h1, h2, ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, h3⟩, h4⟩
  have hKV : K ∈ V := hK.elem.1
  have hqV := TransitiveModel.trans hC hq
  obtain ⟨H₀, hH₀, hQ₀⟩ := hQ 0
  have hde (n : ℕ) : de ℕ (zfNat.{u} n) = n := nt_zfNat n
  obtain ⟨f, hf, hff, hf0, hfs⟩ := exists_sequence_of_definable hF hH₀
    (R := fun k _ y ↦ Q (zfNat (de ℕ k + 1)) y) (by
      unfold Definable3 Q
      nddef [def_below, def_compat hT.mem hT.rel_mem]) fun k hk _ _ ↦ by
        obtain ⟨i, rfl⟩ := mem_omega_iff.mp hk
        rw [hde]
        exact hQ (i + 1)
  have hfQ i : Q (zfNat i) (apply f (zfNat i)) := by
    cases i with
    | zero => exact hf0.symm ▸ hQ₀
    | succ i =>
      have h := hfs _ (zfNat_mem_omega i)
      rw [hde] at h
      exact h
  have hfm i y : ZFSet.pair (zfNat i) y ∈ f ↔ y = apply f (zfNat i) :=
    pair_mem_iff_eq_apply hff (zfNat_mem_omega i)
  have hfF i : apply f (zfNat i) ∈ fin V (conds V T R) :=
    (ZFSet.pair_mem_prod.mp (hff.1 ((hfm i _).mpr rfl))).2
  let E := ZFSet.pairSep (fun k g ↦ ∃ y ∈ fin V (conds V T R), ZFSet.pair k y ∈ f ∧ g ∈ y)
    ZFSet.omega (conds V T R)
  have hE : E ∈ V := pairSep_mem (by unfold Definable2; nddef) hω hC
  have hmE {i : ℕ} {g} : ZFSet.pair (zfNat i) g ∈ E ↔ g ∈ apply f (zfNat i) := by
    refine pair_mem_sep₂.trans ⟨?_, fun h ↦ ⟨zfNat_mem_omega i, ((mem_fin hC).mp (hfF i)).1 h, _,
      hfF i, (hfm i _).mpr rfl, h⟩⟩
    rintro ⟨-, -, y, -, hy, hg⟩
    exact (hfm i y).mp hy ▸ hg
  have hEn {n g} (h : ZFSet.pair n g ∈ E) : ∃ i : ℕ, n = zfNat i :=
    mem_omega_iff.mp (pair_mem_sep₂.mp h).1
  refine ⟨q, sysPoset_le.mpr ⟨hq, hpP, hqp⟩, hqdom, E, hE, fun z hz ↦ ?_, fun n g hg ↦ ?_,
    fun i ↦ ⟨?_,
    fun r hr ↦ ?_⟩⟩
  · obtain ⟨n, -, g, -, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    obtain ⟨i, rfl⟩ := hEn hz
    exact ((hfQ i).1 g (hmE.mp hz)).2
  · obtain ⟨i, rfl⟩ := hEn hg
    exact ((hfQ i).1 g (hmE.mp hg)).1
  · exact ((mem_fin hC).mp (hfF i)).2.subset fun g hg ↦ hmE.mp hg
  · obtain ⟨a, haD, har⟩ := hDd i r hr.mem_left
    obtain ⟨ha, hrC, har⟩ := sysPoset_le.mp har
    obtain ⟨g, hg, s, hs, hsa, hsg⟩ := (hfQ i).2 a ha (har.trans (sysPoset_le.mp hr).2.2) haD
    exact ⟨g, hmE.mpr hg, s, hs, sysPoset_le.mpr ⟨hs, hrC, hsa.trans har⟩,
      sysPoset_le.mpr ⟨hs, ((mem_fin hC).mp (hfF i)).1 hg, hsg⟩⟩

/-- The poset of systems of nodes is reflecting for a suitable parameter. -/
theorem exists_reflectingFor (hT : IsThinTree V T R) (hne : ∃ x, x ∈ T) :
    ∃ c ∈ V, ReflectingFor V (sysPoset hT.mem hT.rel_mem) c := by
  obtain ⟨c, hc, h⟩ := exists_reflectingFor_with_domain hT hne
  exact ⟨c, hc, h.toReflectingFor⟩

/-- The poset of systems of nodes of a thin tree is proper. -/
theorem isProperIn_sysPoset (hT : IsThinTree V T R) (hne : ∃ x, x ∈ T) :
    IsProperIn V (sysPoset hT.mem hT.rel_mem) := by
  obtain ⟨c, hc, h⟩ := exists_reflectingFor hT hne
  exact h.isProperIn hc

/-- Forcing with the systems of nodes of a thin tree gives a bounding extension. -/
theorem bounding_sysPoset (hT : IsThinTree V T R) (hne : ∃ x, x ∈ T) {G : Set ZFSet.{u}}
    (hG : IsGeneric (sysPoset hT.mem hT.rel_mem) G) :
    Bounding V (genericExtension V (sysPoset hT.mem hT.rel_mem).P G) := by
  obtain ⟨c, hc, h⟩ := exists_reflectingFor hT hne
  exact h.bounding hc hG

assert_standard_axioms isProperIn_sysPoset
assert_standard_axioms bounding_sysPoset

end TopologyByExample.Forcing.CompactLSpaces
