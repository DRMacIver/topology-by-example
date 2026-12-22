/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Forced
public import TopologyByExample.Forcing.PartitionTight.Quotient
import TopologyByExample.Forcing.PartitionTight.Switch
import TopologyByExample.Forcing.ProperModels.TraceReflect

/-!
# One step of a fusion with finitely many pieces

If the tree of a table with respect to one order meets a line, then below some condition the tree
with respect to a finer order meets the line, provided that the table is positive for the finer
order. Together with the join of two tables this gives one step of a fusion.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionTight

open TransitiveModel PPointLimit CreatureQSet Encodable PartitionForcing
open ProperIteration (prod_mem_submodel)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
  {C Ω L K I P le le' T J S D O θ N p r : ZFSet.{u}} {ℓ : Line.{u}} {w w' w₀ : Node} {n : ℕ}

/-- **Change of the order.** If the tree of the table `T` for the order `le` meets the line, then
the tree of a larger table for another order meets the line below some condition. -/
theorem reorder (A : ArithModel V θ N) (hF : Fast C Ω ℓ (reals N)) (hs : ℓ.Steep C)
    (hle' : Preord P le') (hPN : P ∈ N) (hlN : le ∈ N) (hlN' : le' ∈ N) (hTN : T ∈ N)
    (hJN : J ∈ N) (hpN : p ∈ N) (hT : PosTable C Ω P le T p w₀)
    (hm : Meets C ℓ (treeAt P le T p) w₀)
    (hTJ : ∀ a ∈ P, ∀ w, ZFSet.pair a p ∈ le → w₀ <+: w → ZFSet.pair a (nd w) ∈ T →
      ZFSet.pair a (nd w) ∈ J)
    (hJ : ∀ a ∈ P, ZFSet.pair a p ∈ le → PosTable C Ω P le' J a w₀) (l : ℕ) :
    ∃ r ∈ N, r ∈ P ∧ ZFSet.pair r p ∈ le ∧ ∃ w, w₀ <+: w ∧ l ≤ w.length ∧ On C ℓ w₀.length w ∧
      ZFSet.pair r (nd w) ∈ T ∧ Meets C ℓ (treeAt P le' J r) w := by
  have hne := A.nonempty
  have hω := A.omega
  have h𝒩 := A.arithClosed
  -- For every node choose a condition.
  have hB := sep_mem_model A.model (prod_mem_submodel A.model hω hPN) (R := fun y ↦
    ∃ w ∈ ZFSet.omega.{u}, ∃ r ∈ P, y = ZFSet.pair w r ∧ ZFSet.pair r p ∈ le ∧
      ZFSet.pair r w ∈ T) (by bdef hne)
  obtain ⟨f, hf, hfB, hfd, hff⟩ := exists_uniformization A.model hω hPN hB
  have hfQ {w : Node} {r : ZFSet.{u}} (hz : ZFSet.pair (nd w) r ∈ f) :
      r ∈ P ∧ ZFSet.pair r p ∈ le ∧ ZFSet.pair r (nd w) ∈ T := by
    obtain ⟨-, w', -, r', hr', he, h⟩ := ZFSet.mem_sep.mp (hfB _ hz)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hr', h⟩
  have hex (w : Node) (hw : w ∈ treeAt P le T p) : ∃ r, ZFSet.pair (nd w) r ∈ f := by
    obtain ⟨r, hr, hrp, hrT⟩ := hw
    obtain ⟨y, -, hy⟩ := hfd _ (nd_mem_omega w) r hr (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨nd_mem_omega w, hr⟩, _, nd_mem_omega w, r, hr, rfl, hrp, hrT⟩)
    exact ⟨y, hy⟩
  have huniq {w : Node} {r r' : ZFSet.{u}} (h1 : ZFSet.pair (nd w) r ∈ f)
      (h2 : ZFSet.pair (nd w) r' ∈ f) : r = r' :=
    hff _ (nd_mem_omega w) _ (hfQ h1).1 _ (hfQ h2).1 h1 h2
  let E (w : Node) : Set Node := {u | ∃ r, ZFSet.pair (nd w) r ∈ f ∧ u ∈ treeAt P le' J r}
  have hE {w : Node} {r : ZFSet.{u}} (h1 : ZFSet.pair (nd w) r ∈ f) : E w = treeAt P le' J r := by
    ext u
    refine ⟨fun ⟨r', h2, hu⟩ ↦ ?_, fun hu ↦ ⟨r, h1, hu⟩⟩
    obtain rfl := huniq h1 h2
    exact hu
  have hEa : Ar (reals N) (fun q : Node × Node ↦ q.2 ∈ E q.1) := by
    have h1 : Ar (reals N) (fun q : Node × Node ↦ q.2 ∈ E q.1) ↔
        Ar (reals N) (fun x : Node ↦ ∃ a b, encode x = encode (a, b) ∧ b ∈ E a) := by
      unfold Ar
      refine iff_of_eq (congrArg (· ∈ reals N) (Set.ext fun n ↦ ?_))
      obtain ⟨x, rfl⟩ := exists_encode n
      simp only [Set.mem_ofPred_eq, encodek, Option.some.injEq, exists_eq_left']
      constructor
      · rintro ⟨q, hq, hJq⟩
        refine ⟨q.1, q.2, ?_, hJq⟩
        have := Denumerable.decode_eq_ofNat (Node × Node) (encode x)
        rw [show (decode (encode x) : Option (Node × Node)) = some q from hq] at this
        rw [Option.some.inj this]
        exact (Denumerable.encode_ofNat _).symm
      · rintro ⟨a, b, hx, hJq⟩
        exact ⟨(a, b), by rw [hx]; exact encodek _, hJq⟩
    rw [h1]
    obtain ⟨K, hK, hKd⟩ := A.exists_rel (E := fun x a b _ _ ↦ encode x = encode (a, b))
      (by arith h𝒩)
    refine A.ar (R := fun x ↦ ∃ w ∈ ZFSet.omega.{u}, ∃ u ∈ ZFSet.omega.{u}, K x w u u u ∧
      ∃ r ∈ P, ZFSet.pair w r ∈ f ∧ ∃ r' ∈ P, ZFSet.pair r' r ∈ le' ∧ ZFSet.pair r' u ∈ J)
        ?_ fun x ↦ ?_
    · bdef hne [hKd _ _ _ _ _ (.var hne 2) (.var hne 1) (.var hne 0) (.var hne 0) (.var hne 0)]
    · simp only [exists_node, hK]
      refine exists_congr fun w ↦ exists_congr fun u ↦ and_congr_right fun _ ↦ ?_
      exact ⟨fun ⟨r, _, h⟩ ↦ ⟨r, h⟩, fun ⟨r, h, h'⟩ ↦ ⟨r, (hfQ h).1, h, h'⟩⟩
  have hTa : Ar (reals N) (· ∈ treeAt P le T p) :=
    A.ar (R := fun x ↦ ∃ r ∈ P, ZFSet.pair r p ∈ le ∧ ZFSet.pair r x ∈ T) (by bdef hne)
      fun _ ↦ Iff.rfl
  obtain ⟨w, hw, h0w, hlw, hon, hmw⟩ := switch (D := E) h𝒩 hF hs hTa
    (fun w x hw ⟨r, hr, hrp, hrT⟩ ↦ ⟨r, hr, hrp, hT.closed r hr w x hrp hw hrT⟩) hm hEa
    (fun w hw h0 ↦ by
      obtain ⟨r, hrs⟩ := hex w hw
      obtain ⟨h1, h2, h3⟩ := hfQ hrs
      rw [hE hrs]
      exact ((hJ r h1 h2).mono hle' h1 h1 (hle'.refl r h1) h0).positive hle' h1
        ⟨r, h1, hle'.refl r h1, hTJ r h1 w h2 h0 h3⟩) l
  obtain ⟨r, hrs⟩ := hex w hw
  obtain ⟨h1, h2, h3⟩ := hfQ hrs
  have hwN : nd w ∈ N := A.nat _
  obtain ⟨r', hrN, hr'⟩ := A.model.pick (sep_mem_model A.model hPN (R := fun z ↦
    ZFSet.pair (nd w) z ∈ f) (by bdef hne)) ⟨_, ZFSet.mem_sep.mpr ⟨h1, hrs⟩⟩
  obtain rfl := huniq hrs (ZFSet.mem_sep.mp hr').2
  exact ⟨r, hrN, h1, h2, w, h0w, hlw, hon, h3, hE hrs ▸ hmw⟩

/-- Each node attached by `J'` to a condition and lying on the line above `w'` gives a node attached
by `J` to this condition, at least as long and lying on the line above `w`. -/
def Traces (P O J' w' J w : ZFSet.{u}) : Prop :=
  ∀ r ∈ P, ∀ u ∈ ZFSet.omega.{u}, ZFSet.pair r u ∈ J' → ZFSet.pair w' u ∈ O →
    ∃ v ∈ ZFSet.omega.{u}, ZFSet.pair r v ∈ J ∧ ZFSet.pair w v ∈ O ∧ ZFSet.pair u v ∈ longRel

/-- The table of a join gives nodes for both tables, also above longer nodes on the line. -/
theorem traces_joined {s : Node} (h1 : w₀ <+: w) (h2 : On C ℓ w₀.length w)
    (hs : s.length = w.length) (h4 : On C ℓ w.length w') :
    Traces P (lineRel C ℓ) (joined P le J S r w s) (nd w') J (nd w₀) ∧
      Traces P (lineRel C ℓ) (joined P le J S r w s) (nd w') S (nd s) := by
  constructor <;> refine fun a _ ↦ forall_node.mpr fun u hu hO ↦ ?_ <;>
    obtain ⟨-, -, v, v', hm, h5, h6⟩ := mem_joined.mp hu <;>
    obtain ⟨h7, h8⟩ := mem_nodeRel.mp hO <;>
    have h9 : On C ℓ w.length u := h4.glue h8 h7 (.refl _ u)
  · exact ⟨_, nd_mem_omega v, h5, mem_nodeRel.mpr ⟨h1.trans hm.left, h2.glue h9 hm.left hm.under⟩,
      mem_nodeRel.mpr hm.under.1.ge⟩
  · refine ⟨_, nd_mem_omega v', h6, mem_nodeRel.mpr ⟨hm.right, ?_⟩, mem_nodeRel.mpr hm.under'.1.ge⟩
    rw [hs]
    exact h9.under hm.under' le_rfl

/-- **One step of the fusion.** The table `J` is joined with the table `S`, and the new condition is
below a condition in `D`. -/
theorem exists_step (A : ArithModel V θ N) (h : Fusing V Q L K I) (hP : Q.P ∈ N) (hl : Q.le ∈ N)
    (hL : L ∈ N) (hF : Fast C Ω ℓ (reals N)) (hs : ℓ.Steep C) (hΩ : ∃ b, b ∈ Ω) (hpN : p ∈ N)
    (hp : p ∈ Q.P) (hJN : J ∈ N) (hJ : Strong Q C Ω L J p w)
    (hm : Meets C ℓ (treeAt Q.P (ord Q L n) J p) w) (hSN : S ∈ N)
    (hS : ∀ r ∈ Q.P, Strong Q C Ω L S r [] ∧ ZFSet.pair r (nd []) ∈ S) (hDN : D ∈ N)
    (hD : ∀ r ∈ Q.P, ∃ d ∈ D, ZFSet.pair (zfNat n) (ZFSet.pair d r) ∈ L) :
    ∃ p' ∈ N, ZFSet.pair (zfNat n) (ZFSet.pair p' p) ∈ L ∧ (∃ c ∈ N, c ∈ D ∧ Q.Le p' c) ∧
      ∃ J' ∈ N, ∃ w' s : Node, Strong Q C Ω L J' p' w' ∧ ZFSet.pair p' (nd w') ∈ J' ∧
        Meets C ℓ (treeAt Q.P (ord Q L (n + 1)) J' p') w' ∧ w <+: w' ∧ On C ℓ w.length w' ∧
          w.length < w'.length ∧ Traces Q.P (lineRel C ℓ) J' (nd w') J (nd w) ∧
            Traces Q.P (lineRel C ℓ) J' (nd w') S (nd s) := by
  have hn := h.preord n
  have hO := ord_mem A hl hL n
  obtain ⟨r, hrN, hr, hrD, hrp, w₁, s, h1, -, h2, h3, h4, h5, hm₁⟩ := join A hF hs hΩ hn hP hO
    hJN hSN hDN (fun _ h ↦ h) hp hpN (hJ.posTable h (.refl hp) n) hm
    ((hS p hp).1.posTable h (.refl hp) n) (fun r hr _ ↦ ⟨r, hr, hn.refl r hr, (hS r hr).2⟩)
    (fun r hr _ ↦ by
      obtain ⟨d, hd, hdr⟩ := hD r hr
      exact ⟨d, (h.le n d r hdr).mem_left, hd, h.mem_ord.mpr hdr⟩) 0
  have hrp' : Q.Le r p := ord_le hrp
  have hJ' : Strong Q C Ω L (joined Q.P Q.le J S r w₁ s) r w₁ :=
    strong_joined h (hJ.mono hrp' h1) (hS r hr).1
  have hJN' : joined Q.P Q.le J S r w₁ s ∈ N := joined_mem A hP hl hJN hSN hrN
  have he : treeAt Q.P (ord Q L n) (joined Q.P (ord Q L n) J S r w₁ s) r =
      treeAt Q.P (ord Q L n) (joined Q.P Q.le J S r w₁ s) r := by
    ext u
    refine exists_congr fun a ↦ and_congr_right fun ha ↦ and_congr_right fun har ↦ ?_
    rw [mem_joined, mem_joined, and_iff_right har,
      and_iff_right (show ZFSet.pair a r ∈ Q.le from ord_le har)]
  rw [he] at hm₁
  obtain ⟨p', hp'N, hp', hp'r, w', h6, h7, h8, h9, hm'⟩ := reorder (le' := ord Q L (n + 1))
    A hF hs (h.preord (n + 1)) hP hO (ord_mem A hl hL (n + 1)) hJN' hJN' hrN
    (hJ'.posTable h (.refl hr) n) hm₁ (fun _ _ _ _ _ h ↦ h)
    (fun a _ ha ↦ hJ'.posTable h (ord_le ha) (n + 1)) (w₁.length + 1)
  obtain ⟨h10, h11⟩ := traces_joined (P := Q.P) (le := Q.le) (J := J) (S := S) (r := r) h1 h2 h3
    h8
  exact ⟨p', hp'N, h.trans n _ _ _ (h.mem_ord.mp hp'r) (h.mem_ord.mp hrp), ⟨r, hrN, hrD,
    ord_le hp'r⟩, _, hJN', w', s, hJ'.mono (ord_le hp'r) h6, h9, hm', h1.trans h6,
    h2.glue h8 h6 (.refl _ _), by have := h1.length_le; omega, h10, h11⟩

end TopologyByExample.Forcing.PartitionTight
