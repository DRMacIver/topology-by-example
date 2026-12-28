/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.LabelFusion
public import TopologyByExample.Forcing.ProperPreservation.Covering.Reflection
public import TopologyByExample.Forcing.ProperPreservation.Covering.Step
import TopologyByExample.Forcing.Iteration.Splice

/-!
# Covering functions at limit stages

Consider a proper countable support iteration, a limit stage `β` and a scheme of names at an earlier
stage `d`. Suppose that at each stage from `d` up to `β` the functions contained in a given relation
are captured by names of the first class, and sequences of these are covered by names of the
second. Then the functions of the extension at stage `β` contained in the relation are captured by
names of the third class.

Below a condition we build a decreasing sequence of conditions along a route to `β` in a countable
elementary submodel, together with names of the first class. All these names are covered by one name
`g` of the third class, fixed in advance, which almost contains every name of the second class
in the submodel.

## Main result

* `captures_limit`: functions at a limit stage are captured.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperPreservation.Covering

open TransitiveModel PPointLimit PPointLimit.Setup PartitionForcing

/-- Densely below the projection of `t` there are extensions covered by `T`, for unboundedly many
indices. -/
@[expose] def Ready {V : Set ZFSet.{u}} [TransitiveModel V] (R Q : ForcingPoset V)
    (A : ZFSet.{u} → Prop) (D ρ X k l s Z T t : ZFSet.{u}) : Prop :=
  ∀ i ∈ ZFSet.omega.{u}, ∀ v ∈ Q.P, v = restrict v k → Q.Le v (restrict t k) →
    ∃ q ∈ Q.P, Q.Le (restrict q k) v ∧ ∃ Z' ∈ names R X, ∃ j ∈ ZFSet.omega.{u}, i ⊆ j ∧
      Next Q A D ρ X l s Z T j q Z'

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {A C E : ZFSet.{u} → Prop} {β d k l s p q X D B Z T ρ θ N g w : ZFSet.{u}}
  {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ} {hl : l ∈ insert κ κ} {hd : d ∈ insert κ κ}
  {G : Set ZFSet.{u}} {c : ℕ → ℕ}

theorem Next.refine (hkl : k ⊆ l) (hlb : l ⊆ β) {j Z' v : ZFSet.{u}}
    (h : Next (P S hβ) A D ρ X l s Z T j q Z') (hv : (P S hk).Le v (restrict q k)) :
    Next (P S hβ) A D ρ X l s Z T j (csIterConcat v k q) Z' := by
  obtain ⟨-, -, hcq, -⟩ := csIterConcat_props S hk hβ (fun _ hx ↦ hlb (hkl hx)) hv.mem_left
    h.1.mem_left hv
  exact ⟨hcq.trans h.1, h.2.1, h.2.2.1.refine hkl hlb h.1.mem_left hv, fun n hn ↦
    ⟨fun ht ↦ ((h.2.2.2 n hn).1 ht).below hcq, fun ht ↦
      ⟨((h.2.2.2 n hn).2 ht).1.below hcq, ((h.2.2.2 n hn).2 ht).2.below hcq⟩⟩⟩

/-- In the extension at stage `k` there is a name `T` in `C` which covers extensions of a given
approximation for unboundedly many indices. -/
theorem exists_cover (H : Scheme (P S hd) X c ρ A C E) (hk' : CoversSequences S hk ρ A C)
    (hl' : Captures S hl X B A)
    (hdk : d ⊆ k) (hkl : k ⊆ l) (hlb : l ⊆ β) (hD : Table (P S hβ) p X D)
    (hB : B ⊆ ZFSet.prod ZFSet.omega (ZFSet.prod (P S hd).P X)) (hDB : Bounded (P S hβ) D B)
    (hs : (P S hβ).Le s p) (hZ : A Z) (ha : AppName (P S hβ) X D k s Z)
    (hG : IsGeneric (P S hk) G) (hg : restrict s k ∈ G) :
    ∃ T, C T ∧ ∀ i : ℕ, ∃ j ≥ i, ∃ q ∈ (P S hβ).P, restrict q k ∈ G ∧ ∃ Z',
      Next (P S hβ) A D ρ X l s Z T (zfNat j) q Z' := by
  have hkb : k ⊆ β := fun _ hx ↦ hlb (hkl hx)
  have hX := hD.set
  have hP := (P S hβ).P_mem
  have hkV := csIter_mem_M S hk
  have hlV := csIter_mem_M S hl
  have hsV : s ∈ M.carrier := trans hP hs.mem_left
  have hZm := (H.sub hX hZ).1
  have hY : names (P S hd) X ∈ M.carrier := names_mem hX
  have hle := definable_le (P S hβ)
  have hh := definable_hitName (Q := P S hβ) hX hD.mem
  have hap := definable_appName (Q := P S hβ) hX hD.mem
  have ht := definable_thr H.width.mem
  have hsd := H.defA
  have hcv := definable_covers (Q := P S hβ) hX hZm
  -- choose a sequence of names in the extension
  let K j q Z' := (P S hβ).Le q s ∧ A Z' ∧ AppName (P S hβ) X D l q Z' ∧
    ∀ n ∈ ZFSet.omega.{u}, ¬ Thr ρ j n → HitName (P S hβ) X D q Z n ∧ Covers (P S hβ) X q Z' Z n
  let L := ZFSet.pairSep (fun j z ↦ ∃ q ∈ (P S hβ).P, ∃ Z' ∈ names (P S hd) X,
    z = ZFSet.pair q Z' ∧ K j q Z') ZFSet.omega (ZFSet.prod (P S hβ).P (names (P S hd) X))
  have hL : L ∈ M.carrier := pairSep_mem (by unfold K; zfdef [hle, hh, hap, ht, hsd, hcv])
    omega_mem (prod_mem hP hY)
  have hLi {j q Z'} : ZFSet.pair j (ZFSet.pair q Z') ∈ L ↔ j ∈ ZFSet.omega ∧ q ∈ (P S hβ).P ∧
      K j q Z' := by
    constructor
    · intro h
      obtain ⟨_, hj, _, -, heq, q', hq, Z'', -, rfl, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, heq'⟩ := ZFSet.pair_inj.mp heq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq'
      exact ⟨hj, hq, h⟩
    · rintro ⟨hj, hq, h⟩
      exact ZFSet.mem_pairSep.mpr ⟨_, hj, _, ZFSet.pair_mem_prod.mpr ⟨hq, H.memA h.2.1⟩, rfl, _,
        hq, _, H.memA h.2.1, rfl, h⟩
  have hVW : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hPW := hVW hP
  have hLW := hVW hL
  have hYW := hVW hY
  have hkW := hVW hkV
  have hGW : genericSet (P S hk) G ∈ (M.extend _ hG).carrier :=
    genericSet_mem_genericExtension _ hG.toIsFilter
  have hgs {t} : t ∈ genericSet (P S hk) G ↔ t ∈ G := mem_genericSet hG.subset
  let F := ZFSet.pairSep (fun j Z' ↦ ∃ q ∈ (P S hβ).P, restrict q k ∈ genericSet (P S hk) G ∧
    ZFSet.pair j (ZFSet.pair q Z') ∈ L) ZFSet.omega (names (P S hd) X)
  have hF : F ∈ (M.extend _ hG).carrier := pairSep_mem (by zfdef) omega_mem hYW
  obtain ⟨e, he, a, ha, hea⟩ := exists_selection hYW hF fun j ↦ by
    obtain ⟨q, hq, hqG, Z', h⟩ := exists_change H hl' hdk hkl hlb hD hB hDB hs hZ ha hG hg j
    exact ⟨Z', H.memA h.2.1, ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega j, _, H.memA h.2.1, rfl,
      q, hq, hgs.mpr hqG, hLi.mpr ⟨zfNat_mem_omega j, hq, h⟩⟩⟩
  have haF (j : ℕ) : ∃ q ∈ (P S hβ).P, restrict q k ∈ G ∧ K (zfNat j) q (a j) := by
    obtain ⟨_, -, _, -, heq, q, hq, hqG, h⟩ := ZFSet.mem_pairSep.mp (ha j).2
    obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp heq
    rw [← h₁, ← h₂] at h
    exact ⟨q, hq, hgs.mp hqG, (hLi.mp h).2.2⟩
  obtain ⟨T, hT, hTr⟩ := hk' G hG e he a (fun j ↦ (haF j).elim fun _ h ↦ h.2.2.2.1) hea
  have hTm := ((mem_powersetIn (prod_mem omega_mem (prod_mem (P S hd).P_mem hX))).mp (H.memC hT)).1
  refine ⟨T, hT, fun i ↦ ?_⟩
  obtain ⟨j, hj, hTr⟩ := hTr i
  obtain ⟨q, hq, hqG, h⟩ := haF j
  obtain ⟨w, hw, hcov⟩ := exists_covers (Q := P S hk) hG hX (H.sub hX h.2.1).1 hTm
    (A := Thr ρ (zfNat j)) (by
      have hjV : zfNat.{u} j ∈ M.carrier := trans omega_mem (zfNat_mem_omega j)
      zfdef [ht]) (fun n hn hthr x hx ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      exact hTr n x hthr hx)
  obtain ⟨v, hv, hvq, hvw⟩ := hG.directed hqG hw
  obtain ⟨hcm, hce, hcq, hcv⟩ := csIterConcat_props S hk hβ hkb hvq.mem_left hq hvq
  exact ⟨j, hj, _, hcm, hce.symm ▸ hv, _, hcq.trans h.1, h.2.1,
    h.2.2.1.refine hkl hlb hq hvq, fun n hn ↦ ⟨fun hthr ↦ (hcov n hn hthr).lift hkb hdk
      (H.sub hX h.2.1).2 hvw.mem_right (hcv.trans (lift_le hβ hkb hvw)), fun hthr ↦
        ⟨(h.2.2.2 n hn hthr).1.below hcq, (h.2.2.2 n hn hthr).2.below hcq⟩⟩⟩

/-- The operations for finding approximations inside a submodel. -/
structure Closed (S : CSIterSpec M κ) (hd : d ∈ insert κ κ) (hβ : β ∈ insert κ κ)
    (A C : ZFSet.{u} → Prop) (D ρ X N : ZFSet.{u}) : Prop where
  ready : Reflects S hβ N (names (P S hd) X) [β, β, (P S hβ).P, names (P S hd) X] fun ν ↦
    C (ν 1) ∧ Ready (P S hd) (P S hβ) A D ρ X (ν 2) (ν 3) (ν 4) (ν 5) (ν 1) (ν 0)
  next : Reflects S hβ N (names (P S hd) X)
    [β, (P S hβ).P, names (P S hd) X, names (P S hd) X, ZFSet.omega] fun ν ↦
    ∃ j ∈ ZFSet.omega.{u}, ν 6 ⊆ j ∧ Next (P S hβ) A D ρ X (ν 2) (ν 3) (ν 4) (ν 5) j (ν 0) (ν 1)

theorem exists_closed (H : Scheme (P S hd) X c ρ A C E) (hD : Table (P S hβ) p X D) :
    ∃ T ∈ M.carrier, ∀ θ N, Model M.carrier θ N → T ∈ N → Closed S hd hβ A C D ρ X N := by
  have hX := hD.set
  have hP := (P S hβ).P_mem
  have hRP := (P S hd).P_mem
  have hβV := csIter_mem_M S hβ
  have hY : names (P S hd) X ∈ M.carrier := names_mem hX
  have hω := omega_mem (M := M.carrier)
  have hle := definable_le (P S hβ)
  have hh := definable_hitName (Q := P S hβ) hX hD.mem
  have hap := definable_appName (Q := P S hβ) hX hD.mem
  have ht := definable_thr H.width.mem
  have hA := H.defA
  have hC := H.defC
  obtain ⟨T₁, h₁, hT₁⟩ := exists_reflects S hβ hY
    (domains := [β, β, (P S hβ).P, names (P S hd) X]) (by simp [hβV, hP, hY]) (R := fun ν ↦
    C (ν 1) ∧ Ready (P S hd) (P S hβ) A D ρ X (ν 2) (ν 3) (ν 4) (ν 5) (ν 1) (ν 0))
    (by unfold Ready Next Covers; zfdef [hle, hh, hap, ht, hA, hC])
  obtain ⟨T₂, h₂, hT₂⟩ := exists_reflects S hβ hY
    (domains := [β, (P S hβ).P, names (P S hd) X, names (P S hd) X, ZFSet.omega])
    (by simp [hβV, hP, hY, hω]) (R := fun ν ↦ ∃ j ∈ ZFSet.omega.{u}, ν 6 ⊆ j ∧
      Next (P S hβ) A D ρ X (ν 2) (ν 3) (ν 4) (ν 5) j (ν 0) (ν 1))
    (by unfold Next Covers; zfdef [hle, hh, hap, ht, hA])
  refine ⟨_, TransitiveModel.pair_mem h₁ h₂, fun θ N hm hN ↦ ?_⟩
  obtain ⟨n₁, n₂⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hN
  exact ⟨hT₁ θ N hm n₁, hT₂ θ N hm n₂⟩

/-- **The step.** An approximation in `N` at stage `k` by a name covered by `g` extends to one at
stage `l` which puts the values below `i` into `g`. -/
theorem exists_next (H : Scheme (P S hd) X c ρ A C E) (hk' : CoversSequences S hk ρ A C)
    (hl' : Captures S hl X B A) (hdk : d ⊆ k) (hkl : k ⊆ l) (hD : Table (P S hβ) p X D)
    (hB : B ⊆ ZFSet.prod ZFSet.omega (ZFSet.prod (P S hd).P X)) (hDB : Bounded (P S hβ) D B)
    (hm : Model M.carrier θ N) (hcl : Closed S hd hβ A C D ρ X N)
    (hgc : ∀ T ∈ N, C T → ∃ m : ℕ, ∀ n, m ≤ n → ∀ a,
      ZFSet.pair (zfNat n) a ∈ T → ZFSet.pair (zfNat n) a ∈ g)
    (hkN : k ∈ N) (hkβ : k ∈ β) (hlN : l ∈ N) (hlβ : l ∈ β) (hsN : s ∈ N) (hs : (P S hβ).Le s p)
    (hZN : Z ∈ N) (hZ : A Z) (hZg : ∀ n ∈ ZFSet.omega, Covers (P S hβ) X s Z g n)
    (ha : AppName (P S hβ) X D k s Z)
    (hG : IsGeneric (P S hk) G) (hg : restrict s k ∈ G) (hqG : q ∈ G)
    (hq : IsNGenericIn M.carrier (P S hk) N q) (i : ℕ) :
    ∃ r ∈ N, (P S hβ).Le r s ∧ restrict r k ∈ G ∧ (∃ Z' ∈ N, A Z' ∧
      (∀ n ∈ ZFSet.omega, Covers (P S hβ) X r Z' g n) ∧ AppName (P S hβ) X D l r Z') ∧
        ∀ n ∈ zfNat i, HitName (P S hβ) X D r g n := by
  have ho := csIter_isOrdinal S hβ
  have hkb : k ⊆ β := ho.isTransitive _ hkβ
  have hlb : l ⊆ β := ho.isTransitive _ hlβ
  have hX := hD.set
  have hP := (P S hβ).P_mem
  have hpre {t} := prefix_iff (S := S) (hβ := hβ) (t := t) hk hkb
  have hZY := H.memA hZ
  have hle := definable_le (P S hβ)
  have hle' := definable_le (P S hk)
  have hh := definable_hitName (Q := P S hβ) hX hD.mem
  have hap := definable_appName (Q := P S hβ) hX hD.mem
  have ht := definable_thr H.width.mem
  have hA := H.defA
  have hkV := csIter_mem_M S hk
  have hlV := csIter_mem_M S hl
  have hsV : s ∈ M.carrier := trans hP hs.mem_left
  have hZm := (H.sub hX hZ).1
  have hY : names (P S hd) X ∈ M.carrier := names_mem hX
  -- a covering name in the submodel
  obtain ⟨t, htN, htP, htG, T, hTN, hTY, hT, htT⟩ := hcl.ready k hk hkN hkβ G hG q hqG hq
    [k, l, s, Z] (.cons ⟨hkN, hkβ⟩ (.cons ⟨hlN, hlβ⟩ (.cons ⟨hsN, hs.mem_left⟩
      (.cons ⟨hZN, hZY⟩ .nil)))) (by
    obtain ⟨T, hT, h⟩ := exists_cover H hk' hl' hdk hkl hlb hD hB hDB hs hZ ha hG hg
    have hTm := trans hY (H.memC hT)
    obtain ⟨u, hu, -, hd'⟩ := simultaneous_dense hG hG.one_mem omega_mem
      (R := fun i t ↦ ∃ q ∈ (P S hβ).P, (P S hk).Le t (restrict q k) ∧ ∃ Z' ∈ names (P S hd) X,
        ∃ j ∈ ZFSet.omega.{u}, i ⊆ j ∧ Next (P S hβ) A D ρ X l s Z T j q Z')
      (by unfold Next Covers; zfdef [hle, hle', hh, hap, ht, hA])
      (fun _ _ _ ⟨q, hq, htq, h⟩ _ hv ↦ ⟨q, hq, hv.trans htq, h⟩) (fun i hi ↦ by
        obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
        obtain ⟨j, hij, q, hq, hqG, Z', h⟩ := h i
        exact ⟨_, hqG, q, hq, .refl (hG.subset hqG), Z', H.memA h.2.1, _, zfNat_mem_omega j,
          zfNat_subset_iff.mpr hij, h⟩)
    have huk := res_self (hG.subset hu)
    refine ⟨u, (hpre.mp (hG.subset hu)).1, huk.symm ▸ hu, T, H.memC hT, hT,
      fun i hi v hv hvk hvu ↦ ?_⟩
    change (P S hβ).Le v (restrict u k) at hvu
    rw [huk] at hvu
    obtain ⟨t, htv, q, hq, htq, Z', hZ', j, hj, hij, h⟩ := hd' i hi v
      ((csIter_le_iff_of_mem S hk hβ hkb (hpre.mpr ⟨hv, hvk⟩) (hG.subset hu)).mp hvu)
    obtain ⟨hcm, hce, -, -⟩ := csIterConcat_props S hk hβ hkb htq.mem_left hq htq
    exact ⟨_, hcm, (congrArg ((P S hβ).Le · v) hce).mpr (lift_le hβ hkb htv), Z', hZ', j, hj, hij,
      h.refine hkl hlb htq⟩)
  -- the index
  obtain ⟨n₀, hn₀⟩ := hgc T hTN hT
  let j₀ := (Finset.range (max n₀ i)).sup c
  -- the next approximation in the submodel
  obtain ⟨r, hrN, hrP, hrG, Z', hZN', hZ', j, hj, hij, hrs, hA', hra, hh⟩ :=
    hcl.next k hk hkN hkβ G hG q hqG hq [l, s, Z, T, zfNat j₀] (.cons ⟨hlN, hlβ⟩
      (.cons ⟨hsN, hs.mem_left⟩ (.cons ⟨hZN, hZY⟩ (.cons ⟨hTN, hTY⟩
        (.cons ⟨elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hkN⟩
          (zfNat_mem_omega j₀), zfNat_mem_omega j₀⟩ .nil))))) (by
    have hTm := trans hY hTY
    have hjV : zfNat.{u} j₀ ∈ M.carrier := trans omega_mem (zfNat_mem_omega j₀)
    obtain ⟨t', ht', ⟨q, hq, htq, h⟩, -⟩ := hG.meets_definable_denseBelow htG
      (Q := fun t ↦ ∃ q ∈ (P S hβ).P, (P S hk).Le t (restrict q k) ∧ ∃ Z' ∈ names (P S hd) X,
        ∃ j ∈ ZFSet.omega.{u}, zfNat j₀ ⊆ j ∧ Next (P S hβ) A D ρ X l s Z T j q Z')
      (by unfold Next Covers; zfdef [hle, hle', hh, hap, ht, hA])
      (fun v hv hvt ↦ by
        have hv' := hpre.mp hv
        obtain ⟨q, hq, hqv, h⟩ := htT _ (zfNat_mem_omega j₀) v hv'.1 hv'.2 (lift_le hβ hkb hvt)
        have hqv' := (csIter_le_iff_of_mem S hk hβ hkb (res_mem hk hq) hv).mp hqv
        exact ⟨_, hqv'.mem_left, hqv', q, hq, .refl hqv'.mem_left, h⟩)
    exact ⟨q, hq, hG.upward ht' htq.mem_right htq, h⟩)
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
  replace hij : j₀ ≤ j := zfNat_subset_iff.mp hij
  replace hrs : (P S hβ).Le r s := hrs
  have hjn (n : ℕ) (h : Thr ρ (zfNat j) (zfNat n)) : max n₀ i ≤ n := by
    by_contra hlt
    exact absurd ((H.width.thr_iff j n).mp h n le_rfl) (not_lt.mpr
      ((Finset.le_sup (f := c) (Finset.mem_range.mpr (not_le.mp hlt))).trans hij))
  refine ⟨r, hrN, hrs, hrG, ⟨Z', hZN', hA', fun n hn ↦ ?_, hra⟩, fun n hn ↦ ?_⟩
  · by_cases h : Thr ρ (zfNat j) n
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      exact ((hh _ hn).1 h).enlarge (hn₀ n ((le_max_left _ _).trans (hjn n h)))
    · exact ((hh n hn).2 h).2.trans ((hZg n hn).below hrs)
  · obtain ⟨n, hni, rfl⟩ := mem_zfNat_nat_iff.mp hn
    refine ((hh _ (zfNat_mem_omega n)).2 fun h ↦ ?_).1.covers hD
      ((hZg _ (zfNat_mem_omega n)).below hrs)
    exact absurd ((le_max_right _ _).trans (hjn n h)) (not_le.mpr hni)

/-- Below every condition some name in `E` is hit by a bounded table. -/
theorem exists_hit (H : Scheme (P S hd) X c ρ A C E) (hprop : CSIterAllProper M S) (hdβ : d ∈ β)
    (hlim : ∀ k ∈ β, insert k k ∈ β)
    (h : ∀ k ∈ β, ∀ hk : k ∈ insert κ κ, d ⊆ k → Captures S hk X B A ∧ CoversSequences S hk ρ A C)
    (hD : Table (P S hβ) p X D) (hB : B ⊆ ZFSet.prod ZFSet.omega (ZFSet.prod (P S hd).P X))
    (hDB : Bounded (P S hβ) D B) (hp : p ∈ (P S hβ).P) :
    ∃ q, (P S hβ).Le q p ∧ ∃ g, E g ∧ ∀ n ∈ ZFSet.omega, HitName (P S hβ) X D q g n := by
  have hX := hD.set
  have hP := (P S hβ).P_mem
  have hdb := (csIter_isOrdinal S hβ).isTransitive _ hdβ
  -- the first approximation
  obtain ⟨K, hK, hpK⟩ := exists_generic M (P S hd) (res_mem hd hp)
  obtain ⟨s, hsp, -, Z, hZ, hsZ⟩ := (h d hdβ hd subset_rfl).1.exists_app H subset_rfl hdb hD hB hDB
    (.refl hp) hK hpK
  obtain ⟨T, hT, hcl⟩ := exists_closed H hD
  obtain ⟨θ, N, hm, hN⟩ := exists_model (V := M.carrier) (xs := [(P S hβ).P, (P S hβ).le,
    TransitiveModel.powersetIn M.carrier (P S hβ).P, T, d, s, Z]) (by
      simp [hP, hT, csIter_mem_M S hd, (P S hβ).le_mem, powersetIn_mem hP,
        trans hP hsp.mem_left, (H.sub hX hZ).1])
  obtain ⟨w, Hw, hw0⟩ := LabelFusion.Route.exists_route_from hprop hdβ hlim hm (hN d (by simp))
    (hm.elem.2.2.1 (hN _ (by simp))) (hN (P S hβ).P (by simp)) (hN (P S hβ).le (by simp))
  have hdw (i : ℕ) : d ⊆ stage w i := by
    rw [← hw0]
    exact Hw.sequence.mono (Nat.zero_le i)
  replace hcl := hcl θ N hm (hN T (by simp))
  obtain ⟨g, hg, hZg, hgc⟩ := H.capture hm (hN Z (by simp)) hZ
  have hgm := trans (names_mem hX) (H.memE hg)
  -- the requirements
  let J i s := (P S hβ).Le s p ∧ (∃ k ∈ β, ZFSet.pair i k ∈ w ∧ ∃ Z ∈ N, A Z ∧
    (∀ n ∈ ZFSet.omega.{u}, Covers (P S hβ) X s Z g n) ∧ AppName (P S hβ) X D k s Z) ∧
      ∀ n ∈ i, HitName (P S hβ) X D s g n
  have hJ : Definable2 M.carrier J := by
    have hle := definable_le (P S hβ)
    have hh := definable_hitName (Q := P S hβ) hX hD.mem
    have ha := definable_appName (Q := P S hβ) hX hD.mem
    have hA := H.defA
    have hcv := definable_covers (Q := P S hβ) hX hgm
    have hNm := hm.elem.1
    have hw := Hw.mem
    have hpV : p ∈ M.carrier := trans hP hp
    have hβV := csIter_mem_M S hβ
    unfold J; zfdef [hle, hh, ha, hA, hcv]
  obtain ⟨q, hqs, hq⟩ := LabelFusion.exists_fusion Hw hJ (fun i K hK q hqK hq s hsN _ hsK hJs ↦ by
    obtain ⟨hsp, ⟨k, -, hk, Z, hZN, hZ, hZg, ha⟩, -⟩ := hJs
    obtain rfl : k = stage w i := (apply_eq_of_mem (isFunction_of_isFunc Hw.func) hk).symm
    obtain ⟨r, hrN, hrs, hrK, ⟨Z', hZN', hZ', hZg', ha'⟩, hh⟩ := exists_next (hl := Hw.index (i+1))
      H (h _ (Hw.info i).2 _ (hdw i)).2 (h _ (Hw.info (i+1)).2 _ (hdw (i+1))).1 (hdw i) (Hw.grow i)
      hD hB hDB hm hcl hgc (Hw.info i).1 (Hw.info i).2 (Hw.info (i+1)).1 (Hw.info (i+1)).2 hsN hsp
      hZN hZ hZg ha hK hsK hqK hq (i+1)
    exact ⟨r, hrN, hrs, hrK, hrs.trans hsp, ⟨_, (Hw.info (i+1)).2, Hw.entry (i+1), Z', hZN', hZ',
      hZg', ha'⟩, hh⟩) hsp.mem_left (hN s (by simp)) ⟨hsp, ⟨_, (Hw.info 0).2, Hw.entry 0, Z,
        hN Z (by simp), hZ, fun n _ ↦ .of_subset fun _ h ↦ hZg h, hw0 ▸ hsZ⟩,
        fun n hn ↦ (ZFSet.notMem_empty n hn).elim⟩
  refine ⟨q, hqs.trans hsp, g, hg, fun n hn ↦ ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  refine .of_dense fun v _ hv ↦ ?_
  obtain ⟨u, huv, r, -, hur, hJr⟩ := hq (n+1) v hv
  exact ⟨u, huv, (hJr.2.2 _ (mem_zfNat_nat_iff.mpr ⟨n, by omega, rfl⟩)).below hur⟩

/-- **Covering at limits.** If at all stages between `d` and a limit stage functions are captured
by names in `A` and sequences of names in `A` are covered by names in `C`, then functions of the
extension at the limit stage are captured by names in `E`. -/
theorem captures_limit (H : Scheme (P S hd) X c ρ A C E) (hprop : CSIterAllProper M S)
    (hdβ : d ∈ β) (hlim : ∀ k ∈ β, insert k k ∈ β) (hX : X ∈ M.carrier) (hBm : B ∈ M.carrier)
    (hB : B ⊆ ZFSet.prod ZFSet.omega (ZFSet.prod (P S hd).P X))
    (h : ∀ k ∈ β, ∀ hk : k ∈ insert κ κ, d ⊆ k →
      Captures S hk X B A ∧ CoversSequences S hk ρ A C) :
    Captures S hβ X B E := fun G hG f hf hfun hfB ↦ by
  obtain ⟨p, hp, D, hD, hDB, hs⟩ := exists_boundedTable hG hX hBm hf hfun hfB
  have hY : names (P S hd) X ∈ M.carrier := names_mem hX
  have hh := definable_hitName (Q := P S hβ) hX hD.mem
  have hE := H.defE
  obtain ⟨q, hq, ⟨g, hgY, hg, hhit⟩, -⟩ := hG.meets_definable_denseBelow hp
    (Q := fun q ↦ ∃ g ∈ names (P S hd) X, E g ∧ ∀ n ∈ ZFSet.omega, HitName (P S hβ) X D q g n)
    (by zfdef [hh, hE]) (fun v hv hvp ↦ by
      obtain ⟨q, hq, g, hg, h⟩ := exists_hit H hprop hdβ hlim h (hD.below hvp) hB hDB hv
      exact ⟨q, hq.mem_left, hq, g, H.memE hg, hg, h⟩)
  exact ⟨g, hg, fun n x hx ↦ (hhit n (ZFSet.pair_mem_prod.mp (hfun.1 hx)).1).captured hD
    (trans hY hgY) hG hfun hs hq hx⟩

end TopologyByExample.Forcing.ProperPreservation.Covering
