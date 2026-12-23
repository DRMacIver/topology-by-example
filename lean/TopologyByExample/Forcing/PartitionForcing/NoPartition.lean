/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Rows
public import TopologyByExample.Forcing.SouslinExtension.Basic
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.SouslinExtension.Cardinals
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Examples.MartinAxiomConsequences

/-!
# No partition after forcing with a Souslin tree

Suppose that point-countable families of closed sets omit points in `M`. Then Cantor space is not
the union of `ℵ₁` disjoint nonempty closed sets in the extension of `M` by a Souslin tree. For a
name of a partition, consider all pairs of a node and an index such that the node is the first
one which decides the piece with this index. The decided pieces form a family in `M`. It is
point-countable, because the nodes for one point form an antichain. A point outside all of
them lies in no piece of the partition.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PartitionForcing

open TransitiveModel

/-- A node `q` puts the sequence `t` in the piece with index `i`. -/
private def In (E q i t : ZFSet.{u}) : Prop := ZFSet.pair q (ZFSet.pair i t) ∈ E

/-- The node `q` puts all initial segments of `x` in the piece with index `i`. -/
private def Along (E x q i : ZFSet.{u}) : Prop := ∀ t ∈ rndBinSeqs.{u}, t ⊆ x → In E q i t

/-- The node `q` decides the piece with index `i`. -/
private def Settles (S E q i : ZFSet.{u}) : Prop :=
  ∀ t ∈ rndBinSeqs.{u}, In E q i t ∨ ∀ r ∈ S, q ⊆ r → ¬In E r i t

/-- The node `q` is the first one above `s` which decides the piece with index `i`. -/
private def First (S E s q i : ZFSet.{u}) : Prop :=
  s ⊆ q ∧ Settles S E q i ∧ ∀ r ∈ S, s ⊆ r → r ⊆ q → Settles S E r i → r = q

/-- The node `q` puts a point in two pieces, or a piece in a neighbourhood of the tree `T`. -/
private def Bad (M : Set ZFSet.{u}) [TransitiveModel M] (T E q : ZFSet.{u}) : Prop :=
  (∃ x ∈ cantorRealsIn M, ∃ i ∈ aleph1In M, ∃ j ∈ aleph1In M, i ≠ j ∧ Along E x q i ∧
    Along E x q j) ∨ ∃ i ∈ aleph1In M, ∃ t ∈ T, ∀ u ∈ T, t ⊆ u → In E q i u

variable {M : Set ZFSet.{u}} [TransitiveModel M] {S T E s : ZFSet.{u}}

private theorem definable_along (hE : E ∈ M) : Definable3 M (Along E) := by
  have hB := rndBinSeqs_mem (M := M)
  unfold Along In
  zfdef

private theorem definable_settles (hS : S ∈ M) (hE : E ∈ M) : Definable2 M (Settles S E) := by
  have hB := rndBinSeqs_mem (M := M)
  unfold Settles In
  zfdef

private theorem definable_first (hS : S ∈ M) (hE : E ∈ M) (hs : s ∈ M) :
    Definable2 M (First S E s) := by
  have h := definable_settles hS hE
  unfold First
  zfdef [h]

private theorem definable_bad (hT : T ∈ M) (hE : E ∈ M) : Definable1 M (Bad M T E) := by
  have hX := cantorRealsIn_mem (M := M)
  have h1 := aleph1In_mem (M := M)
  have h := definable_along hE
  unfold Bad In
  zfdef [h]

/-- The pieces decided by nodes above `s` form a point-countable family, and all of them are nowhere
dense in the tree `T`. -/
private theorem exists_family (hS : S ∈ M) (hST : IsBinarySouslinTreeIn M S) (hE : E ∈ M)
    (hs : s ∈ M) (hT : IsSacksTree M T)
    (hmono : ∀ q ∈ S, ∀ r ∈ S, q ⊆ r → ∀ i t, In E q i t → In E r i t)
    (hbad : ∀ q ∈ S, s ⊆ q → ¬Bad M T E q) :
    ∃ R ∈ M, PointCountable M (aleph1In M) R ∧ IsThin M (aleph1In M) R T ∧
      ∀ q ∈ S, ∀ i ∈ aleph1In M, First S E s q i → ∃ α ∈ aleph1In M, ∀ x, Along E x q i →
        RowBranch R α x := by
  have hB := rndBinSeqs_mem (M := M)
  have h1 := aleph1In_mem (M := M)
  have hTM := hT.1
  have hF := definable_first hS hE hs
  have hA := definable_along hE
  have hsub : ZFSet.omega ⊆ aleph1In M := omega_subset_alephNatIn 1
  obtain ⟨κ, hκ, hκf, hκi⟩ : HasInjectionIn M (ZFSet.prod S (aleph1In M)) (aleph1In M) :=
    hasInjectionIn_trans (prod_mem hS h1) (prod_mem h1 h1) h1
      (hasInjectionIn_prod_map hS h1 h1 h1 (souslinTree_empty_and_inj hS hST).2
        (hasInjectionIn_of_subset h1 fun _ h ↦ h))
      (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In hsub)
  let R := ZFSet.pairSep (fun α t ↦ ∃ q ∈ S, ∃ i ∈ aleph1In M, First S E s q i ∧
    ZFSet.pair (ZFSet.pair q i) α ∈ κ ∧ Along E t q i) (aleph1In M) rndBinSeqs.{u}
  have hR : R ∈ M := pairSep_mem (by zfdef [hF, hA]) h1 hB
  have hRi {α t} : ZFSet.pair α t ∈ R ↔ α ∈ aleph1In M ∧ t ∈ rndBinSeqs.{u} ∧ ∃ q ∈ S,
      ∃ i ∈ aleph1In M, First S E s q i ∧ ZFSet.pair (ZFSet.pair q i) α ∈ κ ∧ Along E t q i := by
    constructor
    · intro h
      obtain ⟨_, hi, _, ht, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hi, ht, h⟩
    · exact fun ⟨hi, ht, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨α, hi, t, ht, rfl, h⟩
  have hinj {q i q' i' α} (hq : q ∈ S) (hi : i ∈ aleph1In M) (hq' : q' ∈ S)
      (hi' : i' ∈ aleph1In M) (h : ZFSet.pair (ZFSet.pair q i) α ∈ κ)
      (h' : ZFSet.pair (ZFSet.pair q' i') α ∈ κ) : q = q' ∧ i = i' :=
    ZFSet.pair_inj.mp (hκi _ (ZFSet.pair_mem_prod.mpr ⟨hq, hi⟩) _
      (ZFSet.pair_mem_prod.mpr ⟨hq', hi'⟩) α (ZFSet.pair_mem_prod.mp (hκf.1 h)).2 h h')
  -- All sequences in one row come from the same node and index.
  have hrow {α t} (h : ZFSet.pair α t ∈ R) : ∃ q ∈ S, ∃ i ∈ aleph1In M, First S E s q i ∧
      ZFSet.pair (ZFSet.pair q i) α ∈ κ ∧ ∀ u, ZFSet.pair α u ∈ R → In E q i u := by
    obtain ⟨-, -, q, hq, i, hi, hf, hα, -⟩ := hRi.mp h
    refine ⟨q, hq, i, hi, hf, hα, fun u hu ↦ ?_⟩
    obtain ⟨-, huB, q', hq', i', hi', -, hα', h⟩ := hRi.mp hu
    obtain ⟨rfl, rfl⟩ := hinj hq hi hq' hi' hα hα'
    exact h u huB fun _ h ↦ h
  refine ⟨R, hR, ⟨fun α hα t _ u hu hut h ↦ ?_, fun x hx hxp ↦ ?_⟩, ⟨hT, fun α hα t ht ↦ ?_⟩,
    fun q hq i hi hf ↦ ?_⟩
  · obtain ⟨-, -, q, hq, i, hi, hf, hαi, h⟩ := hRi.mp h
    exact hRi.mpr ⟨hα, hu, q, hq, i, hi, hf, hαi, fun v hv hvu ↦ h v hv fun _ hz ↦ hut (hvu hz)⟩
  · have hxX : x ∈ cantorRealsIn M := mem_cantorRealsIn.mpr ⟨hx, hxp⟩
    have hone {q i i'} (hq : q ∈ S) (hsq : s ⊆ q) (hi : i ∈ aleph1In M) (hi' : i' ∈ aleph1In M)
        (h : Along E x q i) (h' : Along E x q i') : i = i' := by
      by_contra hne
      exact hbad q hq hsq (.inl ⟨x, hxX, i, hi, i', hi', hne, h, h'⟩)
    let A := ZFSet.sep (fun q ↦ ∃ i ∈ aleph1In M, First S E s q i ∧ Along E x q i) S
    have hAM : A ∈ M := sep_mem_of_definable (by zfdef [hF, hA]) hS
    obtain ⟨c, hc, hcf, hci⟩ := hST.2.2.2.2.2 A hAM ZFSet.sep_subset fun q hq r hr hne hqr ↦ by
      obtain ⟨hqS, i, hi, hf, h⟩ := ZFSet.mem_sep.mp hq
      obtain ⟨hrS, j, hj, hf', h'⟩ := ZFSet.mem_sep.mp hr
      obtain rfl := hone hrS hf'.1 hi hj (fun t ht htx ↦ hmono q hqS r hrS hqr _ _ (h t ht htx)) h'
      exact hne (hf'.2.2 q hqS hf.1 hqr hf.2.1)
    obtain ⟨e, he, hef, hes⟩ := exists_selector_of_definable (M := M) omega_mem h1
      (P := fun n α ↦ ∀ q ∈ S, ∀ i ∈ aleph1In M, ZFSet.pair q n ∈ c → First S E s q i →
        Along E x q i → ZFSet.pair (ZFSet.pair q i) α ∈ κ) (by zfdef [hF, hA]) fun n hn ↦ by
        by_cases h : ∃ q ∈ S, ∃ i ∈ aleph1In M, ZFSet.pair q n ∈ c ∧ First S E s q i ∧
            Along E x q i
        · obtain ⟨q, hq, i, hi, hqn, hf, h⟩ := h
          obtain ⟨α, hα, -⟩ := hκf.2 _ (ZFSet.pair_mem_prod.mpr ⟨hq, hi⟩)
          refine ⟨α, (ZFSet.pair_mem_prod.mp (hκf.1 hα)).2, fun r hr j hj hrn hf' h' ↦ ?_⟩
          obtain rfl := hci q (ZFSet.pair_mem_prod.mp (hcf.1 hqn)).1 r
            (ZFSet.pair_mem_prod.mp (hcf.1 hrn)).1 n hn hqn hrn
          exact hone hq hf.1 hi hj h h' ▸ hα
        · exact ⟨∅, hsub ZFSet.omega_zero, fun q hq i hi h₁ h₂ h₃ ↦
            (h ⟨q, hq, i, hi, h₁, h₂, h₃⟩).elim⟩
    refine ⟨e, he, hef, fun α hα h ↦ ?_⟩
    obtain ⟨q, hq, i, hi, hf, hαi, hr⟩ :=
      hrow (h ∅ empty_mem_rndBinSeqs (ZFSet.empty_subset x))
    have ha : Along E x q i := fun t ht htx ↦ hr t (h t ht htx)
    obtain ⟨n, hn, -⟩ := hcf.2 q (ZFSet.mem_sep.mpr ⟨hq, i, hi, hf, ha⟩)
    have hnw := (ZFSet.pair_mem_prod.mp (hcf.1 hn)).2
    obtain ⟨β, hβ, -⟩ := hef.2 n hnw
    have := hes n hnw q hq i hi hn hf ha
    rw [apply_eq_of_mem (isFunction_of_isFunc hef) hβ] at this
    obtain rfl := (isFunction_of_isFunc hκf).2 _ _ _ hαi this
    exact ⟨n, hnw, hβ⟩
  · by_contra! h
    obtain ⟨q, hq, i, hi, hf, -, hr⟩ := hrow (h t ht fun _ h ↦ h)
    exact hbad q hq hf.1 (.inr ⟨i, hi, t, ht, fun u hu htu ↦ hr u (h u hu htu)⟩)
  · obtain ⟨α, hα, -⟩ := hκf.2 _ (ZFSet.pair_mem_prod.mpr ⟨hq, hi⟩)
    have hα1 := (ZFSet.pair_mem_prod.mp (hκf.1 hα)).2
    exact ⟨α, hα1, fun x h t ht htx ↦ hRi.mpr ⟨hα1, ht, q, hq, i, hi, hf, hα,
      fun v hv hvt ↦ h v hv fun _ hz ↦ htx (hvt hz)⟩⟩

/-- **No partition.** If point-countable families omit points in `M`, then forcing with a Souslin
tree adds no partition of Cantor space into `ℵ₁` closed sets. -/
theorem Avoiding.not_closedPartitionIn (M : CTM.{u}) {S : ZFSet.{u}} (hS : S ∈ M.carrier)
    (hST : IsBinarySouslinTreeIn M.carrier S) {G : Set ZFSet.{u}}
    (hG : IsGeneric (b3SouslinTreePoset S hS hST) G) (h : Avoiding M.carrier) :
    ¬ClosedPartitionIn (M.extend _ hG).carrier := by
  intro hK
  obtain ⟨R, T, hp⟩ := exists_partitions hK
  let K := (M.extend _ hG).carrier
  have hMK : M.carrier ⊆ K := subset_genericExtension _ hG.one_mem
  have h1K : aleph1In K = aleph1In M.carrier := souslinTree_aleph1In_eq M hS hST hG
  have hB := rndBinSeqs_mem (M := M.carrier)
  have h1 := aleph1In_mem (M := M.carrier)
  have hle := @souslinTreePoset_le_iff M S hS hST
  have hT : IsSacksTree M.carrier T := ⟨souslinTree_subset_mem M hS hST hG hp.thin.1.1 hB
    isCountableIn_rndBinSeqs hp.thin.1.2.1, hp.thin.1.2⟩
  obtain ⟨E, hE, hmono, hRE⟩ := exists_decisions M _ hG hp.mem (prod_mem h1 hB)
  have hmono' : ∀ q ∈ S, ∀ r ∈ S, q ⊆ r → ∀ i t, In E q i t → In E r i t :=
    fun q hq r hr hqr i t h ↦ hmono q r _ (hle.mpr ⟨hr, hq, hqr⟩) h
  have hin {q i t} (hq : q ∈ G) (hi : i ∈ aleph1In M.carrier) (ht : t ∈ rndBinSeqs.{u})
      (h : In E q i t) : ZFSet.pair i t ∈ R :=
    (hRE _ (ZFSet.pair_mem_prod.mpr ⟨hi, ht⟩)).mpr ⟨q, hq, h⟩
  have hgood : ∀ q ∈ G, ¬Bad M.carrier T E q := by
    rintro q hq (⟨x, hx, i, hi, j, hj, hne, h, h'⟩ | ⟨i, hi, t, ht, h⟩)
    · obtain ⟨hx, hxp⟩ := mem_cantorRealsIn.mp hx
      exact hne (hp.uniq x (hMK hx) hxp i j (fun t ht htx ↦ hin hq hi ht (h t ht htx))
        fun t ht htx ↦ hin hq hj ht (h' t ht htx))
    · obtain ⟨u, hu, htu, hn⟩ := hp.thin.2 i (h1K.symm ▸ hi) t ht
      exact hn (hin hq hi (hT.2.1 hu) (h u hu htu))
  have hbd := definable_bad hT.1 hE
  obtain ⟨s, hsG, hs, -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun q ↦ Bad M.carrier T E q ∨ ∀ r ∈ S, q ⊆ r → ¬Bad M.carrier T E r)
    (by zfdef [hbd]) fun q hq _ ↦ by
      by_cases h : ∃ r ∈ S, q ⊆ r ∧ Bad M.carrier T E r
      · obtain ⟨r, hr, hqr, h⟩ := h
        exact ⟨r, hr, hle.mpr ⟨hr, hq, hqr⟩, .inl h⟩
      · push Not at h
        exact ⟨q, hq, hle.mpr ⟨hq, hq, fun _ h ↦ h⟩, .inr h⟩
  have hs := hs.resolve_left (hgood s hsG)
  have hsM : s ∈ M.carrier := trans hS (hG.subset hsG)
  obtain ⟨R', hR', hc, hth, hrow⟩ := exists_family hS hST hE hsM hT hmono' hs
  obtain ⟨y, hy, hyp, hyn⟩ := h R' hR' hc ⟨T, hth⟩
  obtain ⟨i, hi, hiy⟩ := hp.cover y (hMK hy) hyp
  have hi : i ∈ aleph1In M.carrier := h1K ▸ hi
  have hiM := trans h1 hi
  have hset := definable_settles hS hE
  obtain ⟨q₀, hq₀, hq₀', hq₀s⟩ := hG.meets_definable_denseBelow hsG
    (Q := fun q ↦ Settles S E q i) (by zfdef [hset]) fun q hq _ ↦ by
      obtain ⟨x, hx, hqx, h⟩ := hST.exists_settling hS hB isCountableIn_rndBinSeqs
        (P := fun t x ↦ In E x i t) (by unfold In; zfdef)
        (fun t _ y hy z hz hyz ↦ hmono' y hy z hz hyz i t) hq
      exact ⟨x, hx, hle.mpr ⟨hx, hq, hqx⟩, h⟩
  let D : Set ZFSet.{u} := {q | q ∈ G ∧ s ⊆ q ∧ Settles S E q i}
  have hD : D.Nonempty := ⟨q₀, hq₀, (hle.mp hq₀s).2.2, hq₀'⟩
  obtain ⟨q, ⟨hq, hsq, hqs⟩, hmin⟩ :=
    (InvImage.wf (fun q ↦ (dom q).rank) wellFounded_lt).has_min D hD
  have hqS := hG.subset hq
  have hf : First S E s q i := by
    refine ⟨hsq, hqs, fun r hr hsr hrq h ↦ ?_⟩
    have hrG := hG.upward hq hr (hle.mpr ⟨hqS, hr, hrq⟩)
    have hdr : dom r ⊆ dom q := fun a ha ↦ by
      obtain ⟨b, hb⟩ := mem_dom.mp ha
      exact mem_dom.mpr ⟨b, hrq hb⟩
    have hqr : dom q ⊆ dom r := by
      have hor := isOrdinal_aleph1In.mem (hST.isOrdinal_dom hr)
      rcases (isOrdinal_aleph1In.mem (hST.isOrdinal_dom hqS)).mem_trichotomous hor with h' | h' | h'
      · exact fun _ hz ↦ hor.isTransitive _ h' hz
      · exact h' ▸ fun _ h ↦ h
      · exact (hmin r ⟨hrG, hsr, h⟩ (ZFSet.rank_lt_of_mem h')).elim
    refine ZFSet.ext fun z ↦ ⟨fun hz ↦ hrq hz, fun hz ↦ ?_⟩
    obtain ⟨α, -, hfq⟩ := hST.1 q hqS
    obtain ⟨a, -, b, -, rfl⟩ := ZFSet.mem_prod.mp (hfq.1 hz)
    obtain ⟨c, hc⟩ := mem_dom.mp (hqr (mem_dom.mpr ⟨b, hz⟩))
    exact (isFunction_of_isFunc hfq).2 _ _ _ hz (hrq hc) ▸ hc
  obtain ⟨α, hα, hrα⟩ := hrow q hqS i hi hf
  refine hyn α hα (hrα y fun t ht hty ↦ (hqs t ht).resolve_right fun hn ↦ ?_)
  obtain ⟨p, hpG, hpt⟩ := (hRE _ (ZFSet.pair_mem_prod.mpr ⟨hi, ht⟩)).mp (hiy t ht hty)
  obtain ⟨r, hr, hrq, hrp⟩ := hG.directed hq hpG
  exact hn r (hle.mp hrq).1 (hle.mp hrq).2.2 (hmono p r _ hrp hpt)

end TopologyByExample.Forcing.PartitionForcing
