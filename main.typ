// Compile with Typst 0.15.1. All fonts are bundled with Typst.
#let title = [Fourth cumulants at every scale in the critical three-dimensional Ising model]
#let author = "Nihilist Narwhal"
#set document(title: title, author: author, keywords: ("critical Ising model", "fourth cumulant", "scaling limits", "random currents"), description: "A proposed all-scale bound for the critical three-dimensional nearest-neighbour Ising model at zero field.")
#set page(paper: "a4", margin: (x: 25mm, top: 24mm, bottom: 23mm),
  header: context {
    let n = counter(page).get().first()
    if n > 1 {
      set text(size: 9.4pt)
      if calc.even(n) {
        [#n #h(1fr) #smallcaps[#author] #h(1fr) #box(width: 1em)]
      } else {
        [#box(width: 1em) #h(1fr) #smallcaps[Fourth cumulants in the critical Ising model] #h(1fr) #n]
      }
    }
  },
  footer: context {
    if counter(page).get().first() == 1 {
      align(center, text(size: 9.4pt, [1]))
    }
  })
#set text(font: "Libertinus Serif", size: 11.5pt, fill: luma(0%), lang: "en", region: "GB")
#set par(justify: true, leading: 0.65em, spacing: 0.82em)
#set heading(numbering: "1.")
#show heading.where(level: 1): it => block(above: 15pt, below: 12pt)[
  #text(size: 14pt, weight: "bold")[#counter(heading).display("1.") #h(3pt)#it.body]]
#show math.equation: set text(font: "New Computer Modern Math", size: 1em)
#show math.equation.where(block: true): set block(above: 0.68em, below: 0.68em)
#let lead(body) = strong(body)
#let qed = [#h(1fr)#box[$square$]]
#let eq(n, body) = block(width: 100%, above: .72em, below: .72em)[#grid(columns: (24pt,1fr,24pt),align: (left+ horizon, center+horizon, right+horizon), [], body, text(size:10.5pt)[(#n)])]
#let RR = math.bb("R")
#let ZZ = math.bb("Z")
#let TT = math.bb("T")
#let EE = math.bb("E")
#let diam = math.op("diam")
#let sech = math.op("sech")
#let cum = math.op("cum")
#let liminf = math.op("lim inf", limits: true)
#let limsup = math.op("lim sup", limits: true)
#let supp = math.op("supp")
#let d = math.upright("d")
#let H = [#text()[\[H\]]]
#let A = [#text()[\[AD\]]]
#let DS = [#text()[\[DSS\]]]
#let adcs = [#text()[\[ADS\]]]

#align(center)[
  #block(width: 96%)[#set par(leading: .42em)
    #text(size: 20pt, weight: "bold")[#title]]
  #v(6pt)
  #text(size: 13pt, smallcaps(author)) \
  #v(2pt)
  #text(size: 10.5pt)[13 December 2026]
]
#v(5pt)
#block(inset: (x: 15pt, y: 4pt))[
  #set text(size: 10.8pt)
  *Abstract.* For the critical nearest-neighbour Ising model on $ZZ^3$ at zero field, Huang obtained a lower bound on the negative fourth cumulant along an unbounded set of dyadic radii. We propose an extension to every sufficiently large radius. Prediction from a single lattice plane gives a uniform lower bound on the growth of the truncated susceptibility. A dilation argument using Huang’s local inverse covariance treats radii at which this growth is slow. Two applications of the four-current inequality then give the bound at the remaining radii. It follows that every nonzero subsequential scaling limit of the spin field fails Wick’s rule.
]
= Main results
We consider the ferromagnetic nearest-neighbour Ising model on $ZZ^3$ at zero field and critical coupling $beta_c$. On finite boxes the free state assigns a configuration $sigma$ weight proportional to $exp(beta_c sum_({x,y}) sigma_x sigma_y)$, where each edge is counted once. Write $G(x)=EE[sigma_0 sigma_x]$, use the maximum norm $|x|$, and put
$ Lambda_R = {x in ZZ^3 : |x| <= R}, quad X_R=sum_(x in Lambda_R) G(x), quad g_R=X_R/R^3. $
For four centred variables we write $U_4$ for their joint fourth cumulant, the fourth moment less the three products of pair moments. Put $J=-U_4/2$. A site denotes its spin and a finitely supported lattice test $f$ denotes $sigma(f)=sum_x f(x)sigma_x$. We extend $G$ and $J$ to spin sums by multilinearity.

#lead[Theorem 1.] For each $K>0$ there are $c_K>0$ and $R_K<infinity$ such that, for every real $R>=R_K$ and every four sites of diameter at most $K R$,
#eq(1, $ J(x_1,x_2,x_3,x_4) >= c_K g_R^2. $)
The sites may coincide. The constant is uniform in their positions.

#lead[Theorem 2.] Put $f_R (x)=f(x slash R)$ and $S_R (f)=sigma(f_R)/sqrt(R^3 X_R)$. The laws of $S_R$ are tight in the strong topology of tempered distributions. For every quartet of nonzero, nonnegative tests $f_1,dots,f_4 in C_c^infinity (RR^3)$,
#eq(2, $ liminf_(R -> infinity) (-cum(S_R (f_1),dots,S_R (f_4))) > 0. $)
Every subsequential limit therefore fails Wick’s rule, even on disjoint supports. This includes any scalar normalization giving a nonzero limit in law on compact smooth tests. The limiting fields are reflection positive across the coordinate planes. Uniqueness and conformal invariance remain open.

#lead[Structure of the proof.] Proposition 7 excludes arbitrarily flat growth of $X_R$ across a doubling. Proposition 9 then treats slow growth at a larger fixed dilation. Faster growth allows a sum over shells in §8. The choice of exponent in that sum rests on the strict inequalities $3/2<7/4<2$.

#v(4pt)
#block[
  #set text(size: 9.6pt)
  #emph[Preprint.] This manuscript has not been peer reviewed. AI systems were used extensively to develop and check the proposed proof and to write this manuscript.
]
#pagebreak()

= Two-point estimates and the four-current inequality
For $0<beta<=beta_c$ use subscripts $beta$ on $G,X$ and $J$ when the coupling must be specified. Thus $X_(beta,s)=sum_(x in Lambda_s) G_beta (x)$. The state is the infinite-volume free state. At criticality it is unique by #adcs. We use divergence of the critical susceptibility and finiteness below criticality as in #A, §5. At fixed sites the free correlations increase to their critical values by finite-volume continuity and monotone exhaustion.

#lead[Spatial comparisons.] Throughout, $C$ may increase from line to line. Constants are uniform for $beta_c/2<=beta<=beta_c$. Write $a_beta (n)=G_beta (n e_1)$. By the Messager–Miracle-Solé inequalities, the transfer representation and the sliding susceptibility estimate in #A, (5.2), Propositions 5.1, 5.3 and Theorem 5.6,
#eq(3, $ a_beta (norm(x)_1) <= G_beta (x) <= a_beta (|x|) <= C frac(X_(beta,abs(x)), abs(x)^3) quad (x != 0), $)
#eq(4, $ X_(beta,t) <= C (t/s)^2 X_(beta,s) quad (t>=s>=1). $)
The last bound in (3) follows by summing the first comparison over an $ell^1$ ball. Each coordinate section of $G_beta$ is even and decreasing in absolute distance. The axial sequence is log-convex, since it is a moment sequence on $[0,1]$. These statements pass to the critical coupling.

#lead[Lemma 3 (mass in an annulus).] Suppose along a sequence $R->infinity$ an annulus $b R<=|x|<=B R$, with $0<b<B$ fixed, carries mass at least $c X_R$, $c>0$. Then for each fixed $L>0$,
#eq(5, $ G(x) >= c_L g_R quad (|x|<=L R). $)
Indeed, (3) gives $a(floor(b R))>=c' g_R$, whereas (3)–(4) give $a(floor(b R/2))<=C_b g_R$. The secant slope of $log a$ between these indices is at least $-C/R$. Convexity extends this lower bound on the slope to the right. Use monotonicity to the left and the first inequality in (3) up to axial distance $ceil(3L R)$. #qed

#lead[Transport of four spins.] We use Proposition 3.2 of Huang #H in the following notation. Let $A_i$ be nonnegative finite spin sums, $a_i (u)=G(A_i,u)$ and
$ H_(i j) (u,w)=a_i (u)a_j (w)+a_i (w)a_j (u). $
For every nonnegative finitely supported weight $b(u,v)$,
#eq(6, $ (sum_(u,v) b(u,v)a_1 (u)a_4 (v)J(A_2,u,A_3,v))^2
 <= J(A_1,A_2,A_3,A_4) cal(E)(b), $)
where the two pairings in the next sum are $12|34$ and $13|24$,
$ cal(E)(b) = sum_(i j | k l) sum_(u,v,w,z) b(u,v)b(w,z) G(u,w)G(v,z) H_(i j) (u,w)H_(k l) (v,z). $
The current representation #H, (8), gives $J>=0$ entrywise. Repeated sites and overlapping supports are allowed in (6). This last point will let us average over translated boxes.


#pagebreak()
= Prediction from a single plane
Write $x=(n,y) in ZZ times ZZ^2$. We work below criticality so that all Fourier series of the two-point function converge absolutely. Integrals on $TT^j=[-pi,pi]^j$ use normalized Haar measure. A hat denotes the transform with phase $exp(-i p dot y)$. Put
$ K_s (p)=sum_(y in ZZ^2) G_beta (s,y) e^(-i p dot y), quad s>=0, quad p in TT^2. $
The transfer representation in #A, Proposition 5.3, gives a positive measure on $[0,1]$ whose $s$-th moment is $K_s (p)$. Indeed, apply that proposition to a plane wave restricted to a transverse box and normalized in $ell^2$, using real and imaginary parts. The relative overlaps of the box and each fixed translate tend to one. Absolute summability gives convergence of the moments, and compactness gives a representing measure. In particular,
#eq(7, $ 0<=K_(s+1)<=K_s, quad K_s^2 <= K_0 K_(2s). $)

#lead[Lemma 4.] Let $nu$ be a finitely supported probability on $ZZ^2$ and $s>=1$. Let $f$ and $f'$ put these weights on the layers $-s$ and $s$, respectively. Then
#eq(8, $ G_beta (f,f') <= 2 integral_(TT^2) |hat(nu)(p)|^2 frac(K_s (p)^2,K_0 (p)) d p. $)

#emph[Proof.] In a large free box put $S={x:x_1=0}$ inside the box. Cut the bonds from layer zero to layer one. For $F=f+f'$, consider the minimum variance of $sigma(F)-sigma(b)$ over weights $b$ on $S$. Restoring the cut bonds can only decrease this minimum by #H, Proposition 7.1. In fact, for a restored bond $u v$ with $u in S$ and optimal residual $W$, the derivative is
$ 2 G(u,W)G(v,W) - 2 J(u,v,W,W) <= 0. $
Because $u in S$, orthogonality gives $G(u,W)=0$. The second has the asserted sign by differentiating the field covariance bound of #DS, Corollary 1.3, twice at zero in the signed direction $W$.

On the cut graph take $b=0$. The two test layers lie in different components because $s>=1$. Disconnection and Griffiths’ inequality bound the resulting cost by the two uncut self-variances added together. Thus the squared norm of the projection of $sigma(F)$ onto the plane spins is at least $2G(f,f')$ in the uncut box.

Let $B_n$ be the uncut plane covariance matrix, extended by identity off the box in $ell^2 (ZZ^2)$. Conditioning first on one parity class and then on the other, the remaining spins are independent with variance at least $sech^2 (6 beta)$. Averaging the two lower bounds gives $B_n >= frac(1,2) sech^2 (6 beta) I$. The row sums are uniformly bounded by susceptibility. Entrywise convergence and domination by the infinite-volume correlations give strong convergence on finite vectors, hence on $ell^2$, to convolution $B$ with $G_beta (0,dot)$. Since the lower bound persists in the limit, the identity
$ B_n^(-1)-B^(-1)= B_n^(-1)(B-B_n)B^(-1) $
gives strong convergence of the inverses.

The plane covariance vector of $F$, extended by zero, likewise converges in $ell^2$ to $v=2 G_beta (s,dot)*nu$. The limiting squared projection norm is $chevron.l v,B^(-1)v chevron.r$. The plane Fourier transforms are $hat(v)=2 K_s hat(nu)$ and the multiplier of $B$ is $K_0$. Plancherel gives (8) after division by two. #qed
#pagebreak()

= A frequency estimate for separated layers
We first show that transverse frequencies on the scale $1/r$ see a definite fraction of the mass in the smaller cube. We suppress $beta in [beta_c/2,beta_c)$ from the notation.

#lead[Lemma 5.] Uniformly for integers $r>=1$ and $|p|<=1/r$,
#eq(9, $ K_0 (p) >= c X_r/r. $)

#emph[Proof.] Let $Q=Lambda_r$, $W=frac(1_Q ast 1_(-Q),abs(Q))$ and $F=hat(G)_beta$. Then $W>=1/8$ on $Q$, $W$ vanishes outside $Lambda_(2r)$, $hat(W)>=0$ and $integral hat(W)=1$. For an integer $L>=4$ define $Delta$ by its transform
$ hat(Delta)(q)=hat(W)(q) product_(j=1)^3 (1-cos(L r q_j)). $
In space this gives $W$ plus at most 26 translates centred at $L r v$, $v in {-1,0,1}^3$ nonzero, with coefficients of modulus at most one. Each translate contributes at most $C X_r/L$ in absolute value against $G_beta$ by (3)–(4), since its support lies at distance at least $L r/2$ and has $O(r^3)$ sites. Fix $L$ large enough that $integral hat(Delta) F>=X_r/16$.

Put $q_star=(1/r,1/r,1/r)$. By the coordinate comparisons of #A, Proposition 5.4 (1)–(2), off the coordinate planes
$ F(q) <= C F(q_star) product_(j=1)^3 max(1,1/(r^2 q_j^2)). $
Indeed in each coordinate use monotonicity of $F$ above $1/r$ and of $sin^2(q_j/2)F(q)$ below it, in absolute frequency. Each factor is bounded by $C L^2$ after multiplication by $1-cos(L r q_j)$. Thus $X_r<=C_L F(q_star)$. For $|p|<=1/r$ integrate $F(u,p)>=F(q_star)$ over $|u|<=1/r$ and use positivity elsewhere to obtain (9). #qed

#lead[Lemma 6.] Along any subcritical sequence with $r/s->0$, $X_r->infinity$ and $X_s<=10X_r$, it is impossible to have, for a fixed $c>0$, both
#eq(10, $ a(4s)>=c a(s), quad a(s)>=c (r/s)^(1/10) X_s/s^3. $)

#emph[Proof.] Set $B=X_s/s^3$, $epsilon=(r/s)^(1/3)$ and take $nu$ uniform on the transverse square of radius $floor(s/4)$. By (3) the left side of (8) is at least $a(4s)$. The geometric sum gives $|hat(nu)(p)|<=min(1,C/(s |p|))$. Split the integral into three parts, fixing $M>1$.

#lead[High frequencies, $|p|>M/s$.] By (7) this part is at most $C M^(-2) integral K_(2s) <= C M^(-2) a(s)$.

#lead[Low frequencies, $|p|<epsilon/s$.] Put $t=s/epsilon$. If $eta$ is uniform on a transverse square of radius $floor(t/8)$ then $|hat(eta)|>=1/2$ on this region, by the bound on the phase. By (7), the contribution is at most
$ C integral |hat(eta)|^2 K_(2s) <= C t^(-2) sum_(|y|<=t) G_beta (2s,y) <= C B s/t. $
Indeed (3)–(4) give $G_beta (2s,y)<= C B s/(s+|y|)$, and the autocorrelation of $eta$ is bounded by $C t^(-2)$. Thus this part is $O(epsilon B)$.
#pagebreak()

#lead[Middle frequencies, $epsilon/s<=|p|<=M/s$.] Since $M/s<=1/r$ eventually, (9) bounds the contribution in (8) by $C(r/X_r) integral_"middle" K_s^2$. For large $s$ let $h=floor(s/(2M))$. At least one transverse coordinate satisfies $|1-e^(-i h p_j)|>=c epsilon/M$. On applying Plancherel in both coordinates we obtain
$ integral_"middle" K_s^2 <= C M^2/epsilon^2 sum_(j=2)^3 sum_(y in ZZ^2) |G_beta (s,y+h e_j)-G_beta (s,y)|^2. $
Here $e_2,e_3$ denote the transverse directions. For fixed last coordinate $z$, the sequence $b(u)=G_beta (s,u,z)$ is even and decreasing for $u>=0$. Its total variation is $2 b(0)$, so $sum_u |b(u+h)-b(u)|^2 <= 2h b(0)^2$. By (3)–(4),
$ sum_z G_beta (s,0,z)^2 <= C B^2 sum_z (s/(s+|z|))^2 <= C s B^2. $
Thus the middle contribution is bounded by
$ C_M r/X_r epsilon^(-2) s^2 B^2 <= C_M epsilon B. $
By (10), $epsilon B/a(s)=O((r/s)^(7/30))$. Fix $M$ large enough to make the high-frequency bound smaller than $c a(s)/2$, then let $r/s$ tend to zero. This contradicts (8) and proves Lemma 6. #qed

= Uniform growth of the susceptibility
#lead[Proposition 7.] At criticality there are $delta>0$ and $R_0$ such that
#eq(11, $ X_(2R)>=(1+delta) X_R quad (R>=R_0). $)

#emph[Proof.] First take integer radii. Suppose $R->infinity$ with $X_(2R)/X_R->1$. No fixed annulus $b R<=|x|<=B R$ can carry a positive fraction of $X_R$ on a subsequence. Otherwise (5) on the annulus between $R$ and $2R$ gives a contradiction. Thus $X_(floor(t R))/X_R->1$ for each $t>0$. Choose $r=o(R)$ by diagonalization with $X_r>= X_R/2$. In particular $r->infinity$, since $X_R->infinity$.

Let $S$ be the first radius above $R$ with $X_S>=2 X_R$. Then $S/R->infinity$ and $X_S<=(2+o(1))X_R$, since (3) bounds a single shell by $C X_S/S$. For the successive radii $s_j=2^j R<S$, put
$ b_j=s_j^3 a(s_j)/X_R, quad j=0,dots,ceil(log_2 (S/R))-1. $
By (3), summing the shells up to $S$ gives $sum_j b_j >= c>0$. Yet $b_0->0$ by summing the lower bound $a(R)$ on $(2 R)/3<=norm(x)_1<=R$, and $b_1<=8b_0$.
#pagebreak()


#lead[Selecting an intermediate scale.] Call an index good if $b_j>=(r/s_j)^(1/10)$. The sum over the other indices is at most $C(r/R)^(1/10)=o(1)$ by a geometric series. We claim that some good index satisfies
$ a(4s_j)>=10^(-3)a(s_j). $
Otherwise, for every good predecessor $j-2$ we have $b_j<=0.064 b_(j-2)$, and for every other predecessor monotonicity gives $b_j<=64 b_(j-2)$. Summing over good indices, including the first two separately, gives
$ 0.936 sum_("good") b_j <= b_0+b_1+64 sum_("other") b_j = o(1), $
contrary to the lower bound on the sum. For such a good $s=s_j$ we have $X_s<=5 X_r$ and $a(s)>=1/5 (r/s)^(1/10) X_s/s^3$.

For each pair $r,s$ choose a subcritical coupling sufficiently close to $beta_c$ to retain at least half the critical values of $X_r$, $a(s)$ and $a(4s)$. The other comparisons follow by monotonicity in the coupling. These choices satisfy the hypotheses of Lemma 6 and (10) with a common positive constant. This contradiction proves (11) for integers. For real radii use $floor(2R)>=2floor(R)$. #qed

= Locality of the inverse covariance
By (11) the annulus between $R$ and $2R$ gives (5) for every sufficiently large radius. Iterating (11) also gives
#eq(12, $ lim_(eta arrow.b 0) limsup_(R->infinity) X_(eta R)/X_R=0, quad X_(2^j R)/X_R >=(1+delta)^j quad (j>=0). $)
For the first assertion iterate from $eta R$ through $floor(log_2 (1/eta))$ doublings, taking $R$ large at fixed $eta$. We now explain why these facts suffice in place of the selected radii of #H.

#lead[From a small quartet to every fixed box.] Suppose that, along a diverging sequence,
#eq(13, $ g_R^(-2) min_(diam<=20 R) J(x_1,x_2,x_3,x_4) ->0. $)
For each fixed $L>0$ let $Y=1_(Lambda_(L R))$. The argument of #H, (18), gives
#eq(14, $ J(Y,Y,Y,Y)=o((R^3 X_R)^2). $)
Indeed, translate a minimizing quartet to start at zero and let $U$ be the uniform average on a translate of the box at distances comparable to $R$ from all four sites. Use (6) with $b=U ⊗ U$. By (5) the two exterior rows are bounded below by $c_L g_R$ on the box. Every row from a site or from $U$ is at most $C_L g_R$ there, by separation or averaging (3)–(4). Hence replacing the exterior pair by $U$ bounds the new $J/g_R^2$ by a constant times the square root of the old one. Repeat for the other pair and undo the averaging to get (14).
#pagebreak()

#lead[Lemma 8 (local inverse, after Huang).] Given any sequence satisfying (13), there is a subsequence along which the measures
$ mu_R=X_R^(-1) sum_(x in ZZ^3) G(x) delta_(x/R) $
converge vaguely to a measure $mu$ of infinite mass with $mu([-1,1]^3)=1$. Its Fourier transform has a positive density $w$ for which, almost everywhere,
#eq(15, $ 1/w(q) = P(q) = sum_(I subset.eq {1,2,3}) c_I product_(i in I) q_i^2, quad c_I>=0. $)

#emph[Proof using the intermediate results of #H.] We give the scale checks because Theorem 1.2 of #H alone only applies to a selected set of radii. By (4) the measures have bounded mass on compact sets and uniformly polynomial growth. Away from zero, (3)–(4) dominate any vague limit by a locally bounded density, bounded by $C/abs(x)$ at infinity. The limit has no atom at zero by (12). Cube boundaries have zero mass, hence the two assertions on mass follow from the definition and (12).

#lead[Prediction and the order of limits.] In the covariance norm
$ norm(f)_mu^2 = integral integral overline(f(x)) f(x+y) d x d mu(y), $
let $Pi_h$ project onto tests supported in the open shell of width $h$ about a cube boundary, taking the closed span. Lemmas 6.1–6.2 of #H give a spectral density $w>=c product_i (1+q_i^2)^(-1)$ and convergence of the prediction energies at continuity widths. Their proofs use the bulk estimates, the nonzero vague limit and the spectral comparisons from #A. In particular the smoothing estimate #H, (24), controls arbitrary signed predictors. The two power bounds in #H, (22), are unnecessary here.

For the cut comparison in #H, §§8–10, the small-distance input (29) is exactly (12). To see where (14) enters, fix $V=Lambda_(L R)$. Translating $i in V$ by all vectors in $Lambda_(R/2)$ and enlarging the box in (14) gives $sum_(l in V) J(i,l,Y,Y)=o(R^3 X_R^2)$ uniformly in $i$. Therefore
$ sup_(i in V) X_R^(-3) sum_(l in V) G(i,l) J(i,l,Y,Y) -> 0. $
Outside distance $eta R$ use (3)–(4). Inside, use $J(i,l,Y,Y)<=G(i,Y)G(l,Y)<=C_L X_R^2$ and then (12). This gives #H, (37). The lower bound on smaller cubes in Proposition 8.6 there follows from (4) with the radii exchanged.

With these inputs, the erasure estimate of #H, Lemma 9.1, and the noisy prediction comparison, Theorem 10.1, give Corollary 10.2 there. To recall the sign argument, let $P_infinity$ and $P_t$ denote exact and penalized prediction errors, with superscripts $0,1$ for the cut and restored graphs. By #H, Proposition 7.1, $B=P_infinity^0-P_infinity^1$ is positive semidefinite. On nonnegative tests at fixed penalty, #H, (45), gives
$ 0<=B(f_R,f_R)<= (P_t^1-P_infinity^1)(f_R,f_R)+o(R^3 X_R). $ The mixed entry across the cut is zero before restoration, so Cauchy–Schwarz bounds the mixed entry afterwards. Take free volume first, then the scaling limit at fixed penalty, then $t->infinity$. Lemma 6.2 of #H makes the normalized upper bound vanish at continuity widths. Thus for each cube and all but countably many widths, the residuals $(I-Pi_h)f$ and $(I-Pi_h)g$ of interior and exterior tests are orthogonal. The simultaneous assertion follows by using a countable dense family as in #H, §10.1.
#pagebreak()

#lead[Locality.] Here is the last step of #H, §11. The lower bound on $w$ makes testing against a compact smooth function $b$ a continuous functional on the covariance space. Its representative has Fourier transform $hat(b)/w$. Indeed the transforms of compact smooth tests are dense in $L^2(w d q)$, since any orthogonal vector multiplied by $w$ has zero inverse transform as a distribution. For $b$ and $d_0$ supported strictly inside and outside a cube, choose an admissible shell avoiding both supports. The closed shell space and the closures of the two residual spaces are mutually orthogonal and span the covariance space. To see spanning, cut tests off near the two shell boundaries, using $norm(f)_mu^2<=mu(B-B) norm(f)_(L^2)^2$ for tests supported in a fixed compact $B$.

The representatives of $b,d_0$ thus belong to opposite residual spaces. Consequently $integral overline(hat(b)) hat(d_0)/w=0$. Taking $b$ to an approximate identity at the origin gives that the inverse transform of $1/w$ is supported at zero. Hence $1/w$ is a polynomial. The spectral lower bound limits its degree to two in each variable. Coordinate reflections give even powers, and nonnegativity on each coordinate subspace gives $c_I>=0$ by taking all coordinates in $I$ large and equal and setting the others to zero. This proves (15). #qed

= A fourth-cumulant bound at a fixed dilation
#lead[Proposition 9.] Put $alpha=7/4$. For some fixed dyadic integer $D>1$ and some $c>0$, all sufficiently large dyadic radii $r$ satisfy
#eq(16, $ X_(D r) <= D^alpha X_r quad ==> quad min_(diam<=20r) J >= c g_r^2. $)

#emph[Proof.] Fix a nonnegative smooth compactly supported function $phi$ with autocorrelation $h=phi ast tilde(phi)$ bounded below by $m>0$ on the unit cube. Here $tilde(phi)(x)=phi(-x)$. Write $0<=h<=M$ and take $supp h subset.eq [-A,A]^3$ with $A$ dyadic. Choose $L$ dyadic so large that $m L^2>M(A L)^alpha$ and put $D=A L$.

Failure of (16) gives a sequence satisfying (13) at $R=r$ with $X_(D r)<=D^alpha X_r$. Take the limit in Lemma 8. For $t>=1$ define
#eq(17, $ T(t)=integral h(x/t) d mu(x) = (2pi)^(-3) integral w(q/t) |hat(phi)(q)|^2 d q. $)
This is the covariance identity applied to $t^(-3) phi(dot/t)$ and multiplied by $t^3$. If $c_emptyset>0$, then $w$ is bounded, contradicting $T(t)>=m mu([-t,t]^3)->infinity$. Thus every surviving monomial in $P$ has degree at least two. In particular $P(q/L)<=L^(-2) P(q)$, so $T(L)>=L^2 T(1)>=m L^2$. But $integral h(x/L) d mu_r (x)<=M D^alpha$ along the sequence. Vague convergence gives a contradiction. #qed

For an explicit choice take $0<=phi<=1$, equal to one on $[-0.9,0.9]^3$ and supported inside $(-1,1)^3$. The overlap of two such inner cubes displaced by at most one in each coordinate has volume at least $0.8^3$. Thus $m=1/2$, $M=8$ and $A=2$ suffice. For $L=2^(24)$ and $D=2^(25)$ the two sides of the strict comparison are $2^(47)$ and $2^(46.75)$. The comparison needs a single dilation, independently of the limiting measure.
#pagebreak()


= Propagation to all scales
#emph[Proof of Theorem 1.] Let $R$ be a large dyadic radius. Descend through $R,R/D,R/D^2,dots$ while the radius is at least the threshold in Proposition 9. Take $r$ to be the first radius satisfying the premise of (16). If none exists, set $r=1$ and use single sites in the argument below. In either case
#eq(18, $ X_s/X_R <= C_D (s/R)^alpha quad (r<=s<=R). $)
Write $t_j=R/D^j$. If the first success is $r=t_k$, the case $k=0$ is immediate. For $k>=1$, we use failure of the test only for $1<=j<k$, obtaining $X_(t_j)<D^(-alpha) X_(t_(j-1))$. For $r<=s<=R$ choose $0<=m<k$ with $t_(m+1)<=s<=t_m$. Thus
$ X_s <= X_(t_m) <= D^(-m alpha) X_R <= D^alpha (s/R)^alpha X_R. $
In particular at $s=r$ we stop at $t_(k-1)=D r$. If all tests fail, iteration reaches the smallest tested radius, bounded by $D$ times the threshold. Monotonicity covers the remaining radii down to one after increasing the constant in (18).

Translate the given sites $A_1,dots,A_4$ so they are in $Lambda_(K R)$. Take a translate $V$ of $Lambda_R$ centred at $ceil((K+10)R)e_1$ and write $N=|V|$. For each $m in V$ let $U_m$ be the uniform probability on $m+Lambda_r$, or the point mass at $m$ in the single-site case. On all these supports $G(A_i,u)$ is between $c_K g_R$ and $C_K g_R$ by (3)–(5). For $U=U_m$ we have
$ G(U,u)<=C g_r quad (u in supp U), quad G(U,U)<=C g_r, quad J(U,U,U,U)>=c g_r^2. $
Use the row sum and (16). For point masses use $J(m,m,m,m)=1$ and absorb the fixed $g_1$.

#lead[First application of (6).] Take $(A_2,U,U,A_3)$ with weight $U ⊗ U$. By nonnegativity the squared sum on the left is at least $c_K g_R^4 g_r^4$. Each pairing on the right has two outside rows and two inside rows. Averaging the two edges costs at most $C g_r^2$, so $cal(E)<=C_K g_R^2 g_r^4$. Cancellation yields
#eq(19, $ J(A_2,U_m,A_3,U_m)>=c_K g_R^2 quad (m in V). $)

#lead[Second application.] Use the original quartet and $b=sum_(m in V) U_m ⊗ U_m$. The left side is at least $c_K N^2 g_R^8$ by (19). The right side is bounded above by
$ C_K g_R^4 J(A_1,A_2,A_3,A_4) sum_(m,n in V) G(U_m,U_n)^2. $
The sum includes overlapping translates. We bound it directly, keeping the two edge averages separate. For fixed $m$, centres within $4r$ contribute $O(r^3 g_r^2)$ by the row sum. For a dyadic shell $s<=|n-m|<2s$ beyond $4r$, (3)–(4) bound the contribution by $C s^3 g_s^2$. By (18) this is at most $C R^3 g_R^2 (s/R)^(2alpha-3)$ up to $R$, and (4) covers the last shell. The same estimate holds at $r$. Since $2alpha-3=1/2>0$, summing the geometric series over shells bounds the double sum by $C N R^3 g_R^2 <= C' N^2 g_R^2$. Altogether,
$ c_K N^2 g_R^8 <= C_K J(A_1,A_2,A_3,A_4) N^2 g_R^6. $
Division proves (1) on dyadic radii. For an arbitrary radius round up to the next dyadic radius. The new $g$ is at least $g_R/8$. #qed
#pagebreak()

= The continuum field
#emph[Proof of Theorem 2.] For four fixed nonnegative tests with compact supports take $K$ larger than the diameter of their union. By multilinearity and (1),
$ -cum(S_R (f_1),dots,S_R (f_4)) >= 2c_K product_(j=1)^4 (R^(-3) sum_x f_j (x/R)). $
The right side tends to $2c_K product_j integral f_j>0$. For each such nonzero test $f$, (5) and the row sum give $c_f<=EE S_R (f)^2<=C_f$, so the strict sign persists with each variance normalized to one.

#lead[Tightness.] We detail the all-scale use of #H, §12. Take a smooth partition of unity $sum_(m in ZZ^3) psi(x-m)=1$, with $psi$ supported in $(-1,1)^3$. For $m,n in ZZ^3$ let
$ Z_(m,n)=S_R (psi(x-m) exp(frac(pi i,2) n dot (x-m))). $
The second moments are uniformly bounded by (4), since each test is bounded on a translate of a fixed cube. Thus $EE sum_(m,n) (1+|m|+|n|)^(-8) |Z_(m,n)|^2<=C$. Balls in this weighted square norm are relatively compact in the norm with exponent $-10$, by finite truncation. This gives tightness in the latter separable Hilbert space.

To recover the field on a Schwartz test $f$, expand $theta(y)f(m+y)$ on the torus of side four, with $theta$ smooth, supported in $(-2,2)^3$ and equal to one on $supp psi$. Its coefficients decay faster than any power jointly in $m,n$, uniformly on bounded sets of Schwartz tests. Pairing with the array gives a continuous map into the strong dual and recovers $S_R$ by the partition of unity.

#lead[Passage of moments.] The spin pairing bound proved in #H, §12, bounds each even moment by the sum over Gaussian pairings with absolute test weights. By (4) this gives uniform eighth moments for every fixed compact smooth test. Hölder’s inequality gives uniform integrability of products of up to four evaluations. Joint convergence therefore carries (2) to every subsequential limit.

Finally let $b_R=sqrt(R^3 X_R)/a_R$ for an alternative positive normalization. If $b_R->0$ along a subsequence, tightness forces the zero field there. If $b_R->infinity$, the variance lower bound and fourth moment upper bound on one positive test contradict tightness by Paley–Zygmund. Along any sequence with nonzero limit we can therefore extract a subsequence with $b_R->b in (0,infinity)$ and $S_R$ convergent in law. Cramér–Wold gives joint convergence from convergence on single tests. This determines every finite collection of the rescaled array coordinates, hence their law in the separable weighted Hilbert space. Tightness and continuous reconstruction give convergence in the strong dual. The limiting fourth cumulant is multiplied by $b^4$. Spin symmetry allows either sign.

For a bounded continuous cylinder function of tests on one side of a coordinate plane, conditioning on the plane spins in a symmetric free box expresses its expectation against its reflected conjugate as a mean square. Taking the free limit and then the field limit proves reflection positivity, as in #H, §12. #qed

#v(4pt)
#lead[References]
#block[
  #set text(size: 9.9pt)
  #set par(leading: .46em,spacing: .75em)
  #H Tzu Chen Huang. #link("https://hexagonmath.org/2612.01421v1")[#emph[A one-bubble inequality and non-Gaussian limits of the critical three-dimensional Ising model.]] Hexagon 2612.01421v1, 12 December 2026.

  #A M. Aizenman and H. Duminil-Copin. #link("https://arxiv.org/abs/1912.07973v4")[#emph[Marginal triviality of the scaling limits of critical 4D Ising and $phi_4^4$ models.]] arXiv:1912.07973v4, §5.

  #adcs M. Aizenman, H. Duminil-Copin and V. Sidoravicius. #link("https://arxiv.org/abs/1311.1937v3")[#emph[Random currents and continuity of Ising model’s spontaneous magnetization.]] arXiv:1311.1937v3.

  #DS J. Ding, J. Song and R. Sun. #link("https://arxiv.org/abs/2107.09243v3")[#emph[A new correlation inequality for Ising models with external fields.]] arXiv:2107.09243v3, Corollary 1.3.
]

