/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.Order.WellQuasiOrder
public import Mathlib.Order.Zorn
public import Mathlib.Order.OrderIsoNat
public import Mathlib.Data.Nat.Pairing

/-!
# Counting products of families of open sets

Cardinal product estimates for Shelah, Sh:233, Observation 2.11.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Cardinal Function
namespace TopologyByExample.ShelahProducts

variable {I : Type} (A : I → Type)

/-- A countably infinite sequence of distinct indices with nondecreasing factor sizes. -/
def Block := {e : ℕ ↪ I // Monotone fun n => #(A (e n))}

/-- The set of indices occupied by a block. -/
def cells (b : Block A) : Set I := range b.val

/-- A family of blocks with disjoint index sets. -/
def Packing (s : Set (Block A)) : Prop := s.Pairwise (fun b c => Disjoint (cells A b) (cells A c))

theorem exists_packing : ∃ s : Set (Block A), Packing A s ∧ (⋃ b ∈ s, cells A b)ᶜ.Finite := by
  classical
  obtain ⟨s,hs⟩ := zorn_subset {s | Packing A s} fun c hc hd => by
    refine ⟨⋃₀ c,?_,fun d hd => subset_sUnion_of_mem hd⟩
    rintro a ⟨t,ht,ha⟩ b ⟨u,hu,hb⟩ hne
    obtain ⟨v,hv,hta,hub⟩ := hd.directedOn _ ht _ hu
    exact hc hv (hta ha) (hub hb) hne
  refine ⟨s,hs.1,?_⟩
  by_contra hinf
  let r := (⋃ b ∈ s, cells A b)ᶜ
  let e := Set.Infinite.natEmbedding r hinf
  obtain ⟨g,hg⟩ := wellQuasiOrdered_le.exists_monotone_subseq fun n => #(A (e n).val)
  let b : Block A := ⟨⟨fun n => (e (g n)).val,
      Subtype.val_injective.comp (e.injective.comp g.injective)⟩,
    fun m n h => hg m n h⟩
  have dis (a : Block A) (ha : a ∈ s) : Disjoint (cells A b) (cells A a) := by
    apply Set.disjoint_left.mpr
    rintro x ⟨n,rfl⟩ hn
    exact (e (g n)).property (mem_iUnion₂.mpr ⟨a,ha,hn⟩)
  have hnew : Packing A (insert b s) := by
    rintro x (rfl|hx) y (rfl|hy) hne
    · exact (hne rfl).elim
    · exact dis y hy
    · exact (dis x hx).symm
    · exact hs.1 hx hy hne
  have hmem : b ∈ s := hs.2 hnew (subset_insert _ _) (mem_insert _ _)
  exact Set.disjoint_left.mp (dis b hmem) (mem_range_self 0) (mem_range_self 0)

/-- If every factor's countable power and the product itself are at most an infinite
cardinal `M`, then so is the countable power of the product. -/
theorem pack_product_power {M : Cardinal} (hi : ℵ₀ ≤ M) (hA : ∀ i, Nonempty (A i))
    (hf : ∀ i, #(A i) ^ ℵ₀ ≤ M) (hp : #(∀ i, A i) ≤ M) :
    (#(∀ i, A i)) ^ ℵ₀ ≤ M := by
  classical
  obtain ⟨s,hs,hr⟩ := exists_packing A
  let r := (⋃ b ∈ s, cells A b)ᶜ
  let d (p : s × ℕ) := p.1.val.val p.2
  have hd : Injective d := by
    rintro ⟨b,i⟩ ⟨c,j⟩ he
    by_cases h : b = c
    · subst c
      exact Prod.ext rfl (b.val.val.injective he)
    · exact (Set.disjoint_left.mp (hs b.property c.property (Subtype.coe_ne_coe.mpr h))
        (mem_range_self i) (show b.val.val i ∈ cells A c.val from ⟨j,he.symm⟩)).elim
  have hrs : ∀ i : I, i ∉ r → ∃ p : s × ℕ, d p = i := by
    intro i hi
    have hh : i ∈ ⋃ b ∈ s, cells A b := by simpa [r] using hi
    obtain ⟨b,hb,n,hn⟩ := mem_iUnion₂.mp hh
    exact ⟨(⟨b,hb⟩,n),hn⟩
  let Q := ∀ p : s × ℕ, A (d p)
  let restr (f : ∀ i, A i) : Q := fun p => f (d p)
  have surj : Surjective restr := by
    intro q
    let extf (i : I) : A i := if h : ∃ p, d p = i then h.choose_spec ▸ q h.choose else (hA i).some
    refine ⟨extf,funext fun p => ?_⟩
    change (if h : ∃ t, d t = d p then h.choose_spec ▸ q h.choose else (hA _).some) = _
    have h : ∃ t, d t = d p := ⟨p,rfl⟩
    simp only [h, dite_true]
    have he := hd h.choose_spec
    grind
  have hQ : #Q ≤ M := (mk_le_of_surjective surj).trans hp
  let emb (b : s) (k j : ℕ) : A (b.val.val j) ↪ A (b.val.val (Nat.pair k j)) :=
    ((le_def _ _).mp (b.val.property (Nat.right_le_pair ..))).some
  let bit (f : ℕ → ∀ i, A i) (b : s) (p : ℕ × ℕ) : A (b.val.val (Nat.pairEquiv p)) :=
    emb b p.1 p.2 (f p.1 (b.val.val p.2))
  let compress (f : ℕ → ∀ i, A i) : Q := fun p =>
    (Equiv.piCongrLeft (fun n => A (p.1.val.val n)) Nat.pairEquiv (bit f p.1)) p.2
  have unpack (f : ℕ → ∀ i, A i) (b : s) (i j : ℕ) :
      compress f (b,Nat.pairEquiv (i,j)) = emb b i j (f i (b.val.val j)) := by
    exact Equiv.piCongrLeft_apply_apply _ _ _ _
  let R := ∀ p : r, ℕ → A p.val
  let enc (f : ℕ → ∀ i, A i) : R × Q := (fun p n => f n p.val, compress f)
  have inj : Injective enc := by
    intro f g hg
    funext n i
    by_cases hm : i ∈ r
    · exact congrArg (fun t : R × Q => t.1 ⟨i,hm⟩ n) hg
    · obtain ⟨⟨b,j⟩,rfl⟩ := hrs i hm
      apply (emb b n j).injective
      exact (unpack f b n j).symm.trans
          ((congrArg (fun t : R × Q => t.2 (b,Nat.pairEquiv (n,j))) hg).trans
        (unpack g b n j))
  have : Finite r := hr.to_subtype
  have hR : #R ≤ M := by
    calc #R = prod (fun p : r => #(ℕ → A p.val)) := mk_pi _
         _ ≤ _ := prod_le_prod _ (fun _ : r => M) fun p => by simpa using hf p.val
         _ = M ^ #r := by simp
         _ ≤ M := pow_le hi (lt_aleph0_of_finite _)
  calc
    _ = #(ℕ → ∀ i, A i) := by simp
    _ ≤ _ := mk_le_of_injective inj
    _ = #R * #Q := by simp
    _ ≤ M * M := by gcongr
    _ = _ := mul_eq_self hi

/-- If both exponents preserve all strictly smaller cardinals below m, an exponent which
pushes m upward already bounds the power of m at the other exponent. -/
theorem cofinal_truncation {m d e : Cardinal.{0}} (hm : ℵ₀ ≤ m) (hbad : m < m ^ d)
    (hd : ∀ c < m, c ^ d ≤ m) (he : ∀ c < m, c ^ e ≤ m) : m ^ e ≤ m ^ d := by
  classical
  let J := m.ord.ToType
  have hJ : #J = m := mk_ord_toType _
  have : NoMaxOrder J := Cardinal.noMaxOrder hm
  have hi (a : J) : #(Iio a) < m :=
    (mk_Iio_lt a (by simp [J])).trans_eq hJ
  have hc (a : J) : #(Iic a) < m := by
    obtain ⟨b,hab⟩ := exists_gt a
    exact (mk_le_mk_of_subset (Iic_subset_Iio.mpr hab)).trans_lt (hi _)
  have ex : ∃ f : d.out → J, ∀ a, ∃ n, a < f n := by
    by_contra! h
    have hbnd (f : d.out → J) : ∃ a, ∀ n, f n < a := by
      obtain ⟨a,ha⟩ := h f
      obtain ⟨b,hb⟩ := exists_gt a
      exact ⟨b,fun n => (ha n).trans_lt hb⟩
    choose bound hb using hbnd
    let enc (f : d.out → J) : Σ a : J, d.out → Iio a :=
      ⟨bound f,fun n => ⟨f n,hb f n⟩⟩
    have inj : Injective enc := by
      intro f g e
      funext i
      exact congrArg (fun q : Σ a : J, d.out → Iio a => (q.2 i).val) e
    apply hbad.not_ge
    calc m ^ d = #(d.out → J) := by simp [hJ]
         _ ≤ _ := mk_le_of_injective inj
         _ = _ := mk_sigma _
         _ ≤ _ := sum_le_sum _ (fun _ : J => m) fun a => by simpa using hd _ (hi a)
         _ = m * m := by simp [hJ,sum_const]
         _ = m := mul_eq_self hm
  obtain ⟨f,hf⟩ := ex
  let enc (v : e.out → J) (j : d.out) (i : e.out) : Iic (f j) :=
      ⟨min (v i) (f j),show min (v i) (f j) ≤ f j from min_le_right _ _⟩
  have inj : Injective enc := by
    intro a b hab
    funext i
    obtain ⟨j,hj⟩ := hf (max (a i) (b i))
    have ha := (le_max_left ..).trans hj.le
    have hb := (le_max_right ..).trans hj.le
    have hh := congrArg Subtype.val (congrFun (congrFun hab j) i)
    simpa [enc,min_eq_left ha,min_eq_left hb] using hh
  calc m ^ e = #(e.out → J) := by simp [hJ]
       _ ≤ _ := mk_le_of_injective inj
       _ = _ := mk_pi _
       _ ≤ _ := prod_le_prod _ (fun _ : d.out => m) fun j => by simpa using he _ (hc (f j))
       _ = _ := by simp

/-- The smallest base whose d-th power reaches b. -/
noncomputable def root (b d : Cardinal.{0}) := sInf {c | b ≤ c ^ d}

/-- Basic properties of the least `d`-th root `root b d` of `b` when `b < b ^ d`. -/
theorem root_laws {b d : Cardinal.{0}} (hd : ℵ₀ ≤ d) (hb : b < b ^ d) :
    root b d ≤ b ∧ b ≤ (root b d) ^ d ∧ (root b d) ^ d = b ^ d ∧
    ∀ c < root b d, c ^ d < root b d := by
  let S := {c : Cardinal.{0} | b ≤ c ^ d}
  have h₁ : root b d ≤ b := csInf_le' (s := S) hb.le
  have h₂ : b ≤ root b d ^ d := csInf_mem (s := S) ⟨b,hb.le⟩
  have idemp (c : Cardinal.{0}) : (c ^ d) ^ d = c ^ d := by rw [← power_mul,mul_eq_self hd]
  refine ⟨h₁,h₂,le_antisymm (power_le_power_right h₁)
      ((power_le_power_right h₂).trans_eq (idemp _)),?_⟩
  intro c hc
  by_contra! hh
  apply hc.not_ge
  exact csInf_le' (s := S) (h₂.trans ((power_le_power_right hh).trans_eq (idemp _)))

theorem root_infinite {b d : Cardinal.{0}} (hd : ℵ₀ ≤ d) (h2 : 2 ^ d ≤ b) (hb : b < b ^ d) :
    ℵ₀ ≤ root b d := by
  by_contra! hh
  have hz := (root_laws hd hb).2.2.1
  have hu : (root b d) ^ d ≤ 2 ^ d := by
    calc
      _ ≤ (2 ^ d) ^ d := power_le_power_right (hh.le.trans (hd.trans (cantor d).le))
      _ = _ := by rw [← power_mul,mul_eq_self hd]
  exact hb.not_ge (hz ▸ (hu.trans h2))

theorem root_strict_anti {b d e : Cardinal.{0}} (hd : ℵ₀ ≤ d) (hde : d ≤ e)
    (h2 : 2 ^ e ≤ b) (hb : b < b ^ d) (hh : b ^ d < b ^ e) : root b e < root b d := by
  obtain ⟨hd₁,hd₂,hd₃,hd₄⟩ := root_laws hd hb
  obtain ⟨_,_,he₃,he₄⟩ := root_laws (hd.trans hde) (hb.trans hh)
  have hm := root_infinite (hd.trans hde) h2 (hb.trans hh)
  have hmd := root_infinite hd ((power_le_power_left two_ne_zero hde).trans h2) hb
  apply lt_of_le_of_ne
  · exact csInf_le' (s := {c : Cardinal.{0} | b ≤ c ^ e})
      (hd₂.trans (power_le_power_left (aleph0_pos.trans_le hmd).ne' hde))
  · intro heq
    rw [heq] at he₃ he₄ hm
    have hbad : root b d < root b d ^ d := hd₁.trans_lt (hb.trans_eq hd₃.symm)
    exact hh.not_ge (he₃.symm ▸ (hd₃ ▸ cofinal_truncation hm hbad
        (fun c hc => (hd₄ c hc).le) (fun c hc => (he₄ c hc).le)))

theorem finitely_many_powers (b : Cardinal.{0}) :
    {v : Cardinal.{0} | ∃ d, ℵ₀ ≤ d ∧ 2 ^ d ≤ b ∧ b < v ∧ v = b ^ d}.Finite := by
  classical
  by_contra hi
  let S := {v : Cardinal.{0} | ∃ d, ℵ₀ ≤ d ∧ 2 ^ d ≤ b ∧ b < v ∧ v = b ^ d}
  let a := Set.Infinite.natEmbedding S hi
  choose d hd h2 hlt heq using fun n : ℕ => (a n).property
  obtain ⟨g,hg⟩ := wellQuasiOrdered_le.exists_monotone_subseq d
  have hnz : b ≠ 0 := ((cantor (d 0)).trans_le (h2 0)).ne_bot
  have des : StrictAnti (fun n => root b (d (g n))) := by
    intro i j hij
    have hmono := hg _ _ hij.le
    have hneq : b ^ d (g i) ≠ b ^ d (g j) := by
      rw [← heq,← heq]
      exact fun eq => hij.ne (g.injective (a.injective (Subtype.ext eq)))
    exact root_strict_anti (hd _) hmono (h2 _) ((hlt _).trans_eq (heq _))
      (lt_of_le_of_ne (power_le_power_left hnz hmono) hneq)
  exact not_strictAnti_of_wellFoundedLT _ des

/-- Distinct representatives when every candidate set has cardinality at least
that of the entire index set. The well-order is chosen with small initial segments. -/
theorem many_representatives {J K : Type} (S : J → Set K) (hS : ∀ j, #J ≤ #(S j)) :
    ∃ f : J ↪ K, ∀ j, f j ∈ S j := by
  classical
  obtain ⟨_,_,ho⟩ := exists_ord_eq_type_lt J
  have fresh (j : J) (g : ∀ t : J, t < j → K) :
      ∃ k ∈ S j, k ∉ range (fun t : Iio j => g t.val t.property) := by
    by_contra! h
    exact (mk_Iio_lt j ho).not_ge ((hS j).trans ((mk_le_mk_of_subset h).trans mk_range_le))
  let step (j : J) (g : ∀ t : J, t < j → K) := (fresh j g).choose
  let f := wellFounded_lt.fix step
  have fg (j : J) : f j = step j (fun t _ => f t) := WellFounded.fix_eq _ _ j
  have diff {j k : J} (hjk : j < k) : f k ≠ f j := by
    intro he
    have h := (fresh k (fun t _ => f t)).choose_spec.2
    exact h ⟨⟨j,hjk⟩,(fg k).symm.trans he |>.symm⟩
  refine ⟨⟨f,fun {a b} he => ?_⟩,
      fun j => by change f j ∈ S j; rw [fg j]; exact (fresh j (fun t _ => f t)).choose_spec.1⟩
  rcases lt_trichotomy a b with h|h|h
  · exact (diff h he.symm).elim
  · exact h
  · exact (diff h he).elim

/-- A partial dependent tuple may be extended by choices on every unused index. -/
theorem cardinal_restrict {J K : Type} (V : K → Type) (hV : ∀ k, Nonempty (V k)) (e : J ↪ K) :
    #(∀ j, V (e j)) ≤ #(∀ k, V k) := by
  classical
  let res (f : ∀ k, V k) (j : J) := f (e j)
  apply mk_le_of_surjective (f := res)
  intro q
  let extf (i : K) : V i := if h : ∃ p, e p = i then h.choose_spec ▸ q h.choose else (hV i).some
  refine ⟨extf,funext fun p => ?_⟩
  change (if h : ∃ t, e t = e p then h.choose_spec ▸ q h.choose else (hV _).some) = _
  have h : ∃ t, e t = e p := ⟨p,rfl⟩
  simp only [h,dite_true]
  have he := e.injective h.choose_spec
  grind

/-- If a product exceeds a uniform infinite bound for its factors, its value is
a pure power of the bound. The exponent needs at most as many coordinates as the product. -/
theorem product_is_power {b : Cardinal.{0}} (hb : ℵ₀ ≤ b) (hA : ∀ i, Nonempty (A i))
    (ha : ∀ i, #(A i) ≤ b) (hbig : b < #(∀ i, A i)) :
    ∃ d, ℵ₀ ≤ d ∧ d ≤ #I ∧ #(∀ i, A i) = b ^ d := by
  classical
  let P := #(∀ i, A i)
  let val (s : Set I) := #(∀ i : s, A i.val)
  let ht (s : Set I) := ⨆ i : s, Order.succ #(A i.val)
  have upper (s : Set I) : val s ≤ P := cardinal_restrict A hA (Embedding.subtype _)
  let V := {s : Set I | val s = P}
  have hv : (univ : Set I) ∈ V := by
    exact mk_congr (Equiv.piCongrLeft A (Equiv.Set.univ I))
  let sizes := (fun s : Set I => #s) '' V
  let m := sInf sizes
  obtain ⟨s₀,hs₀,hm₀⟩ := csInf_mem (s := sizes) ⟨_,_,hv,rfl⟩
  let ranks := ht '' {s : Set I | s ∈ V ∧ #s = m}
  obtain ⟨J,⟨hval,hcard⟩,hlo⟩ := csInf_mem (s := ranks) ⟨_,_,⟨hs₀,hm₀⟩,rfl⟩
  have hmin {s : Set I} (h : val s = P) : m ≤ #s := csInf_le' (s := sizes) ⟨s,h,rfl⟩
  have hht {s : Set I} (h : val s = P) (hc : #s = m) : ht J ≤ ht s :=
    hlo.trans_le (csInf_le' (s := ranks) ⟨s,⟨h,hc⟩,rfl⟩)
  change val J = P at hval
  have hbound : P ≤ b ^ #J := by
    calc P = val J := hval.symm
         _ = _ := mk_pi _
         _ ≤ _ := prod_le_prod _ (fun _ : J => b) fun j => ha j.val
         _ = _ := by simp
  have hJ : ℵ₀ ≤ #J := by
    by_contra! h
    exact hbig.not_ge (hbound.trans (pow_le hb h))
  have htail (i : J) : #J ≤ #({k : I | k ∈ J ∧ #(A i.val) ≤ #(A k)} : Set I) := by
    let H := {k : I | k ∈ J ∧ #(A i.val) ≤ #(A k)}
    let L := {k : I | k ∈ J ∧ #(A k) < #(A i.val)}
    have hHL : val J ≤ val H * val L := by
      let enc (f : ∀ j : J, A j.val) :
          (∀ j : H, A j.val) × (∀ j : L, A j.val) :=
        (fun p => f ⟨p.val,p.property.1⟩,fun p => f ⟨p.val,p.property.1⟩)
      have hinj : Injective enc := by
        intro f g e
        funext j
        by_cases hh : #(A i.val) ≤ #(A j.val)
        · exact congrArg (fun q : (∀ j : H, A j.val) × (∀ j : L, A j.val) =>
            q.1 ⟨j.val,j.property,hh⟩) e
        · exact congrArg (fun q : (∀ j : H, A j.val) × (∀ j : L, A j.val) =>
            q.2 ⟨j.val,j.property,lt_of_not_ge hh⟩) e
      exact (mk_le_of_injective hinj).trans_eq (by simp [val])
    by_contra! h
    have hH : val H < P := lt_of_le_of_ne (upper _) (fun he => h.not_ge (hcard.trans_le (hmin he)))
    have hL : val L = P := by
      apply le_antisymm (upper _)
      by_contra! hsm
      exact (mul_lt_of_lt (hb.trans hbig.le) hH hsm).not_ge (hval.symm.trans_le hHL)
    have hcl : #L = m := le_antisymm
        ((mk_le_mk_of_subset (show L ⊆ J from fun _ k => k.1)).trans_eq hcard)
      (hmin hL)
    have hsup : ht L ≤ #(A i.val) := ciSup_le' fun j => Order.succ_le_of_lt j.property.2
    have hlti : #(A i.val) < ht J := (Order.lt_succ _).trans_le (le_ciSup bddAbove_of_small i)
    exact hlti.not_ge ((hht hL hcl).trans hsup)
  let W (p : J × J) := {k : I | k ∈ J ∧ #(A p.2.val) ≤ #(A k)}
  obtain ⟨e,he⟩ := many_representatives W fun p => by
    simpa [W,mk_prod,mul_eq_self hJ] using htail p.2
  let emb (q : J × J) : A q.2.val ↪ A (e q) := ((le_def _ _).mp (he q).2).some
  let enc (f : J → ∀ j : J, A j.val) (q : J × J) : A (e q) := emb q (f q.1 q.2)
  have hinj : Injective enc := by
    intro f g h
    funext i j
    exact (emb (i,j)).injective (congrFun h (i,j))
  have hfix : P ^ #J ≤ P := by
    calc P ^ #J = #(J → ∀ j : J, A j.val) := by simp [← hval,val]
         _ ≤ _ := mk_le_of_injective hinj
         _ ≤ _ := cardinal_restrict A hA e
  exact ⟨#J,hJ,mk_set_le _,le_antisymm hbound ((power_le_power_right hbig.le).trans hfix)⟩

end TopologyByExample.ShelahProducts
